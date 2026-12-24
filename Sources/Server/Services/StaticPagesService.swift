import Foundation
import OrderedCollections
import Yams

extension URLsProviderUseCase {
    public static func staticPages(in rootDirectory: URL) -> Self {
        .init {
            print("Finding static pages files in \(rootDirectory)")
            guard let directoryEnumerator = FileManager.default.enumerator(
                at: rootDirectory,
                includingPropertiesForKeys: nil,
                options: [.skipsHiddenFiles]
            ) else {
                return ([], rootDirectory)
            }

            let urls = directoryEnumerator.compactMap { item -> URL? in
                guard let url = item as? URL, url.pathExtension == "md" else {
                    return nil
                }
                return url
            }
            return (urls, rootDirectory)
        }
    }
}

public actor StaticPagesService {
    private typealias StaticPages = [String: StaticPage]

    private let loadPageURLs: URLsProviderUseCase
    private let markdownRenderer: MarkdownRenderer
    private let cachePages: Bool
    private let includeDrafts: Bool
    private let baseURL: URL?
    private var loadingPagesTask: Task<StaticPages, Never>?
    private var cachedPages: StaticPages?

    public init(
        pageURLsUseCase: URLsProviderUseCase,
        markdownRenderer: MarkdownRenderer,
        cachePages: Bool = true,
        includeDrafts: Bool = false,
        baseURL: URL? = nil,
    ) {
        loadPageURLs = pageURLsUseCase
        self.markdownRenderer = markdownRenderer
        self.cachePages = cachePages
        self.includeDrafts = includeDrafts
        self.baseURL = baseURL
    }

    public func pages() async -> [StaticPage] {
        Array(await getPages().values)
    }

    public func page(slug: String) async -> StaticPage? {
        if cachePages {
            return await getPages()[slug]
        } else {
            let (pageURLs, baseURL) = loadPageURLs()
            for pageURL in pageURLs {
                let pageSlug = self.slug(from: pageURL, relativeTo: baseURL)
                if slug == pageSlug {
                    return try? loadPage(at: pageURL, relativeTo: baseURL)
                }
            }

            return nil
        }
    }

    private func getPages() async -> StaticPages {
        if cachePages, let cachedPages {
            return cachedPages
        } else if let loadingPagesTask {
            if cachePages {
                return await loadingPagesTask.value
            } else {
                loadingPagesTask.cancel()
            }
        }

        let loadingPagesTask = Task { @concurrent () -> StaticPages in
            let (pageURLs, baseURL) = loadPageURLs()

            return await withTaskGroup(of: StaticPage?.self) { [weak self] taskGroup in
                for pageURL in pageURLs {
                    taskGroup.addTask {
                        try? self?.loadPage(at: pageURL, relativeTo: baseURL)
                    }
                }

                var pages: StaticPages = [:]

                for await page in taskGroup {
                    if let page {
                        if pages[page.slug] == nil {
                            pages[page.slug] = page
                        } else {
                            print("Found duplicate static pages for slug “\(page.slug)”")
                        }
                    }
                }

                return pages
            }
        }
        self.loadingPagesTask = loadingPagesTask
        let pages = await loadingPagesTask.value
        if !Task.isCancelled {
            self.loadingPagesTask = nil
            cachedPages = pages
        }
        return pages
    }

    private nonisolated func loadPage(at pageURL: URL, relativeTo: URL) throws -> StaticPage? {
        do {
            print("Loading static page at \(pageURL)")

            guard let data = FileManager.default.contents(atPath: pageURL.path) else {
                print("Failed to get contents for static page at \(pageURL)")
                return nil
            }
            guard let source = String(data: data, encoding: .utf8) else {
                print("Failed to parse static page data as UTF8 string at \(pageURL)")
                return nil
            }
            let page = try parsePage(source: source, url: pageURL, relativeTo: relativeTo)
            print("Successfully loaded \(page.title) from \(pageURL)")
            return page
        } catch {
            print("Failed to parse static page contents at \(pageURL): \(error)")
            return nil
        }
    }

    private nonisolated func parsePage(source: String, url: URL, relativeTo: URL) throws -> StaticPage {
        let (frontmatter, contentMarkdown) = splitPage(from: source)

        let slug = slug(from: url, relativeTo: relativeTo)
        let (contents, firstHeadingOneText) = markdownRenderer.render(contentMarkdown, baseURL: baseURL)
        lazy var titleByFileName = url.deletingPathExtension().lastPathComponent

        if let frontmatter {
            let decoder = YAMLDecoder()
            let metadata = try decoder.decode(StaticPageFrontmatter.self, from: frontmatter)

            return StaticPage(
                slug: slug,
                title: metadata.title ?? firstHeadingOneText ?? titleByFileName,
                metaDescription: metadata.description,
                robots: metadata.robots,
                hasHeadingOne: firstHeadingOneText != nil,
                contentMarkdown: contentMarkdown,
                contentHTML: contents,
                publishDate: metadata.date,
                updateDate: metadata.updateDate,
                draft: metadata.draft,
            )
        } else {

            return StaticPage(
                slug: slug,
                title: firstHeadingOneText ?? titleByFileName,
                metaDescription: nil,
                hasHeadingOne: firstHeadingOneText != nil,
                contentMarkdown: contentMarkdown,
                contentHTML: contents,
                publishDate: nil,
                updateDate: nil,
                draft: false,
            )
        }
    }

    private nonisolated func splitPage(from source: String) -> (frontmatter: String?, contentMarkdown: String) {
        let splits = source.split(separator: "\n---\n", maxSplits: 1, omittingEmptySubsequences: false)
        guard splits.count == 2 else {
            return (nil, source)
        }

        let frontmatter = String(splits[0])
        let contentMarkdown = String(splits[1].drop(while: { $0.isNewline || $0.isWhitespace }))

        return (frontmatter, contentMarkdown)
    }

    private nonisolated func slug(from fileURL: URL, relativeTo: URL) -> String {
        guard fileURL.absoluteString.hasPrefix(relativeTo.absoluteString) else {
            fatalError()
        }
        return String(
            fileURL
                .deletingPathExtension()
                .absoluteString
                .dropFirst(relativeTo.absoluteString.count)
                .replacingOccurrences(of: " ", with: "-")
        )
    }
}

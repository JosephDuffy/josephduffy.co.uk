import Vapor

public func configure(_ app: Application) async throws {
    let rootURL = URL(fileURLWithPath: app.directory.workingDirectory, isDirectory: true)
    app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    let websiteURL = if let environmentURL = ProcessInfo.processInfo.environment["WEBSITE_URL"].flatMap(URL.init(string:)) {
        environmentURL
    } else {
        URL(string: "http://localhost:8080/")!
    }
    let siteMetadata = SiteMetadata(
        baseURL: websiteURL,
        buildDate: #buildTimeDate(),
        buildCommit: BuildCommit(
            hash: BuildMetadata.gitCommit,
            isDirty: BuildMetadata.isDirty,
        ),
    )
    let markdownRenderer = MarkdownRenderer()
    let cacheStaticPages = app.environment != .development

    let contentRepository = BlogPostsService(
        postURLsUseCase: .blogPosts(in: rootURL.appendingPathComponent("data/posts", isDirectory: true)),
        markdownRenderer: markdownRenderer,
        cachePosts: cacheStaticPages,
        includeDrafts: app.environment == .development,
        baseURL: websiteURL,
    )
    let feedService = FeedService(websiteURL: websiteURL)

    if cacheStaticPages {
        Task {
            // Warm the cache for the posts.
            _ = await contentRepository.posts()
        }
    }

    let staticPagesService = StaticPagesService(
        pageURLsUseCase: .staticPages(in: rootURL.appendingPathComponent("data/pages", isDirectory: true)),
        markdownRenderer: markdownRenderer,
        cachePages: cacheStaticPages,
        includeDrafts: app.environment == .development,
    )

    if cacheStaticPages {
        Task {
            // Warm the cache for the pages.
            _ = await staticPagesService.pages()
        }
    }

    app.middleware.use(CustomErrorMiddleware(siteMetadata: siteMetadata))

    try routes(
        app,
        siteMetadata: siteMetadata,
        contentRepository: contentRepository,
        staticPagesService: staticPagesService,
        feedService: feedService,
    )
}

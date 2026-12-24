import Elementary
import Vapor
import VaporElementary

public struct StaticPagesController: RouteCollection, Sendable, StaticPathsProvider {
    private let siteMetadata: SiteMetadata
    private let staticPagesService: StaticPagesService

    public init(siteMetadata: SiteMetadata, staticPagesService: StaticPagesService) {
        self.siteMetadata = siteMetadata
        self.staticPagesService = staticPagesService
    }

    public func boot(routes: RoutesBuilder) {
        routes.get("**", use: page)
    }

    public func getStaticPaths() async -> [String] {
        var paths: [String] = []

        let pages = await staticPagesService.pages()
        for page in pages where !page.draft && page.allowsIndexing {
            paths.append(page.slug)
        }

        return paths
    }

    func page(request: Request) async throws -> Response {
        var slug = String(request.url.path.dropFirst())
        var requestsMarkdown = false

        if slug.hasSuffix(".md") {
            slug = String(slug.dropLast(3))
            requestsMarkdown = true
        }

        guard
            let page = await staticPagesService.page(slug: slug)
        else {
            throw Abort(.notFound)
        }

        if requestsMarkdown {
            let response = Response(status: .ok)
            response.headers.contentType = HTTPMediaType(type: "text", subType: "markdown")
            response.body = .init(string: page.contentMarkdown)
            return response
        } else {
            let htmlResponse = HTMLResponse {
                SitePage(
                    title: page.title,
                    metaDescription: page.metaDescription,
                    robots: page.robots,
                    siteMetadata: siteMetadata,
                ) {
                    if !page.hasHeadingOne {
                        h1 { page.title }
                    }
                    HTMLRaw(page.contentHTML)
                }
            }
            return try await htmlResponse.encodeResponse(for: request)
        }
    }
}

import Vapor
import VaporElementary

public struct HomeController: RouteCollection, Sendable, StaticPathsProvider {
    private let siteMetadata: SiteMetadata
    private let blogPostsService: BlogPostsService

    public init(siteMetadata: SiteMetadata, blogPostsService: BlogPostsService) {
        self.siteMetadata = siteMetadata
        self.blogPostsService = blogPostsService
    }

    public func boot(routes: RoutesBuilder) {
        routes.get(use: index)
    }

    public func getStaticPaths() async -> [String] {
        [
            "",
        ]
    }

    func index(request: Request) async -> HTMLResponse {
        let posts = await blogPostsService.posts()
        return HTMLResponse {
            SitePage(title: "Joseph Duffy", omitTitleSuffix: true, siteMetadata: siteMetadata) {
                HomeView(posts: Array(posts.prefix(5)))
            }
        }
    }
}

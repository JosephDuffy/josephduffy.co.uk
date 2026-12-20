import Vapor
import VaporElementary

public struct BlogController: RouteCollection, Sendable, StaticPathsProvider {
    private let siteMetadata: SiteMetadata
    private let blogPostsService: BlogPostsService

    public init(siteMetadata: SiteMetadata, blogPostsService: BlogPostsService) {
        self.siteMetadata = siteMetadata
        self.blogPostsService = blogPostsService
    }

    public func boot(routes: RoutesBuilder) {
        let postsGroup = routes.grouped("posts")
        postsGroup.get(use: index)
        postsGroup.get(":slug", use: post)
    }

    public func getStaticPaths() async -> [String] {
        var paths = [
            "posts",
        ]

        let posts = await blogPostsService.posts()
        for post in posts where !post.draft {
            paths.append("posts/\(post.slug)")
        }

        return paths
    }

    func index(request: Request) async -> HTMLResponse {
        let posts = await blogPostsService.posts()
        return HTMLResponse {
            SitePage(title: "Posts", siteMetadata: siteMetadata) {
                PostsIndexView(posts: posts)
            }
        }
    }

    func post(request: Request) async throws -> HTMLResponse {
        guard
            let slug = request.parameters.get("slug"),
            let post = await blogPostsService.post(slug: slug)
        else {
            throw Abort(.notFound)
        }
        return HTMLResponse {
            SitePage(title: post.title, siteMetadata: siteMetadata) {
                PostDetailView(post: post)
            }
        }
    }
}

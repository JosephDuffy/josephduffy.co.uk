import Vapor
import VaporElementary

public struct BlogFeedsController: RouteCollection, Sendable {
    private let blogPostsService: BlogPostsService
    private let feedService: FeedService

    public init(baseURL: URL, blogPostsService: BlogPostsService) {
        self.blogPostsService = blogPostsService
        feedService = FeedService(websiteURL: baseURL)
    }

    public func boot(routes: RoutesBuilder) {
        routes.get("rss.xml", use: rssFeed)
        routes.get("atom.xml", use: atomFeed)
        routes.get("feed.json", use: jsonFeed)
    }

    func rssFeed(request: Request) async throws -> Response {
        let posts = await blogPostsService.posts()
        let response = Response(status: .ok)
        response.headers.contentType = HTTPMediaType(type: "application", subType: "rss+xml")
        response.body = .init(string: try feedService.rss(posts: posts))
        return response
    }

    func atomFeed(request: Request) async throws -> Response {
        let posts = await blogPostsService.posts()
        let response = Response(status: .ok)
        response.headers.contentType = HTTPMediaType(type: "application", subType: "atom+xml")
        response.body = .init(string: try feedService.atom(posts: posts))
        return response
    }

    func jsonFeed(request: Request) async throws -> Response {
        let posts = await blogPostsService.posts()
        let response = Response(status: .ok)
        response.headers.contentType = HTTPMediaType(type: "application", subType: "feed+json")
        response.body = .init(string: try feedService.json(posts: posts))
        return response
    }
}

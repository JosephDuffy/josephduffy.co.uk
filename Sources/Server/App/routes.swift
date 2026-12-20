import Elementary
import Vapor
import VaporElementary

func routes(
    _ app: Application,
    siteMetadata: SiteMetadata,
    contentRepository: ContentRepository,
    feedService: FeedService,
) throws {
    app.get("404") { _ in
        return HTMLResponse {
            SitePage(title: "Joseph Duffy", siteMetadata: siteMetadata) {
                p {
                    "404 Not Found"
                }
            }
        }
    }

    app.get { _ async in
        let posts = await contentRepository.posts()
        return HTMLResponse {
            SitePage(title: "Joseph Duffy", siteMetadata: siteMetadata) {
                HomeView(posts: Array(posts.prefix(5)))
            }
        }
    }

    let blogController = BlogController(siteMetadata: siteMetadata, blogPostsService: contentRepository)
    try app.register(collection: blogController)

    app.get("rss.xml") { _ async throws in
        let posts = await contentRepository.posts()
        let response = Response(status: .ok)
        response.headers.contentType = HTTPMediaType(type: "application", subType: "rss+xml")
        response.body = .init(string: try feedService.rss(posts: posts))
        return response
    }

    app.get("atom.xml") { _ async throws in
        let posts = await contentRepository.posts()
        let response = Response(status: .ok)
        response.headers.contentType = HTTPMediaType(type: "application", subType: "atom+xml")
        response.body = .init(string: try feedService.atom(posts: posts))
        return response
    }

    app.get("feed.json") { _ async throws in
        let posts = await contentRepository.posts()
        let response = Response(status: .ok)
        response.headers.contentType = HTTPMediaType(type: "application", subType: "feed+json")
        response.body = .init(string: try feedService.json(posts: posts))
        return response
    }

    let sitemapController = SitemapController(
        baseURL: siteMetadata.baseURL,
        pathProviders: [blogController],
    )
    try app.register(collection: sitemapController)
}

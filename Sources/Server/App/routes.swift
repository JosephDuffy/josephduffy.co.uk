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

    let homeController = HomeController(siteMetadata: siteMetadata, blogPostsService: contentRepository)
    try app.register(collection: homeController)

    let blogController = BlogController(siteMetadata: siteMetadata, blogPostsService: contentRepository)
    try app.register(collection: blogController)

    let blogFeedsController = BlogFeedsController(baseURL: siteMetadata.baseURL, blogPostsService: contentRepository)
    try app.register(collection: blogFeedsController)

    let sitemapController = SitemapController(
        baseURL: siteMetadata.baseURL,
        pathProviders: [
            homeController,
            blogController,
        ],
    )
    try app.register(collection: sitemapController)
}

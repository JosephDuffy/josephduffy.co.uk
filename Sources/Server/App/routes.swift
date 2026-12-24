import Elementary
import Vapor
import VaporElementary

func routes(
    _ app: Application,
    siteMetadata: SiteMetadata,
    contentRepository: ContentRepository,
    staticPagesService: StaticPagesService,
    feedService: FeedService,
) throws {

    let homeController = HomeController(siteMetadata: siteMetadata, blogPostsService: contentRepository)
    try app.register(collection: homeController)

    let blogController = BlogController(siteMetadata: siteMetadata, blogPostsService: contentRepository)
    try app.register(collection: blogController)

    let blogFeedsController = BlogFeedsController(baseURL: siteMetadata.baseURL, blogPostsService: contentRepository)
    try app.register(collection: blogFeedsController)

    let appsController = AppsController(siteMetadata: siteMetadata)
    try app.register(collection: appsController)

    let staticPagesController = StaticPagesController(siteMetadata: siteMetadata, staticPagesService: staticPagesService)
    try app.register(collection: staticPagesController)

    let sitemapController = SitemapController(
        baseURL: siteMetadata.baseURL,
        pathProviders: [
            homeController,
            blogController,
            appsController,
            staticPagesController,
        ],
    )
    try app.register(collection: sitemapController)
}

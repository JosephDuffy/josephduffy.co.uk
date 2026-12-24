import Elementary
import Vapor

public struct SitePage<Content: HTML & Sendable>: HTMLDocument, Sendable {
    public let title: String

    public let lang = "en-GB"

    private let metaDescription: String?
    private let robots: String?
    private let canonicalURL: String?
    private let appStoreBanner: String?

    private let siteMetadata: SiteMetadata

    private let content: Content

    public init(
        title: String,
        omitTitleSuffix: Bool = false,
        metaDescription: String? = nil,
        robots: String? = nil,
        canonicalURL: String? = nil,
        appStoreBanner: String? = nil,
        siteMetadata: SiteMetadata,
        @HTMLBuilder content: () -> Content
    ) {
        let baseTitle: String
        if let environment = try? Environment.detect(), environment == .development {
            baseTitle = "Dev: \(title)"
        } else {
            baseTitle = title
        }

        if omitTitleSuffix {
            self.title = baseTitle
        } else {
            self.title = "\(baseTitle) - Joseph Duffy"
        }

        self.metaDescription = metaDescription
        self.robots = robots
        self.canonicalURL = canonicalURL
        self.appStoreBanner = appStoreBanner
        self.siteMetadata = siteMetadata
        self.content = content()
    }

    public var head: some HTML {
        meta(.charset(.utf8))
        meta(.name(.viewport), .content("width=device-width, initial-scale=1, viewport-fit=cover"))
        if let metaDescription {
            meta(.name(.description), .content(metaDescription))
        }
        if let robots {
            meta(.name("robots"), .content(robots))
        }
        if let canonicalURL {
            link(.rel("canonical"), .href(canonicalURL))
        }
        if let appStoreBanner {
            meta(.name("apple-itunes-app"), .content(appStoreBanner))
        }
        link(.rel(.stylesheet), .href("/styles/global.css"))
        link(.rel(.icon), .href("/favicon.ico"))
    }

    public var body: some HTML {
        a(.href("#main"), .id("skip-to-content")) { "Skip to content" }
        header(.id("header")) {
            nav {
                a(.href("/")) { "Home" }
                a(.href("/posts")) { "Blog Posts" }
                a(.href("/apps")) { "Apps" }
            }
        }
        main(.id("main")) {
            content
        }
        footer(.id("footer")) {
            p(.class("disclaimer")) {
                "Joseph can make mistakes. Check important info."
            }
            nav {
                a(.href("/contact")) { "Contact" }
                a(.href("/projects")) { "Projects" }
                a(.href("/privacy")) { "Privacy" }
                a(.href("/yetii")) { "Yetii Ltd." }
                a(.href("/bio")) { "Bio" }
            }
            p(.class("copyright")) {
                "© Joseph Duffy. Blog posts published under "
                a(.href("https://creativecommons.org/licenses/by/4.0/")) { "CC-BY-4.0" }
                ", unless otherwise specified."
            }
            p(.class("metdata")) {
                "Build date: \(siteMetadata.buildDate). Commit \(siteMetadata.buildCommit.hash)"
                if siteMetadata.buildCommit.isDirty {
                    " (dirty)"
                }
            }
        }
    }
}

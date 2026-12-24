import Elementary
import Foundation
import Vapor
import VaporElementary

struct AppsController: RouteCollection, Sendable, StaticPathsProvider {
    let siteMetadata: SiteMetadata

    func boot(routes: RoutesBuilder) {
        let apps = routes.grouped("apps")
        apps.get(use: index)
        let app = apps.grouped(":slug")
        app.get(use: detail)
        app.get("changelog", use: changelog)
        app.get("privacy", use: privacy)
    }

    func getStaticPaths() async -> [String] {
        var paths = ["apps"]
        for app in AppCatalog.all {
            let path = "apps/\(app.slug)"
            if app.marketingWebsiteURL == nil {
                paths.append(path)
            }
            if app.externalPrivacyPolicyURL == nil {
                paths.append("\(path)/privacy")
            }
            paths.append("\(path)/changelog")
        }
        return paths
    }

    func index(request: Request) -> HTMLResponse {
        HTMLResponse {
            SitePage(
                title: "Apps I've Made",
                metaDescription: "Apps for iOS and macOS by Joseph Duffy.",
                siteMetadata: siteMetadata,
            ) {
                h1 { "Apps I've Made" }
                ul(.class("app-grid")) {
                    for app in AppCatalog.all {
                        li(.class("app-card")) {
                            a(.class("app-card-heading"), .href(app.pageURL)) {
                                AppIcon(app: app)
                                h2 { app.name }
                            }
                            p { app.shortDescription }
                            AppDownloadLinks(app: app, campaign: "apps-page")
                        }
                    }
                }
                p {
                    "All of my apps are released in my company's name, "
                    a(.href("/yetii")) { "Yetii Ltd." }
                }
            }
        }
    }

    func detail(request: Request) throws -> HTMLResponse {
        let app = try app(for: request)
        let description = MarkdownRenderer.render(app.fullDescription).contents
        let storeBanner = app.appID.map { id in
            if let clipID = app.appClipBundleIdentifier {
                "app-id=\(id), app-clip-bundle-id=\(clipID)"
            } else {
                "app-id=\(id)"
            }
        }
        return HTMLResponse {
            SitePage(
                title: "\(app.name) App",
                metaDescription: app.shortDescription,
                canonicalURL: app.marketingWebsiteURL,
                appStoreBanner: storeBanner,
                siteMetadata: siteMetadata,
            ) {
                div(.class("app-heading")) {
                    AppIcon(app: app)
                    div {
                        h1 { app.name }
                        AppDownloadLinks(app: app, campaign: "app-page")
                    }
                }
                nav(
                    .class("app-links"),
                    HTMLAttribute(name: "aria-label", value: "App information"),
                ) {
                    a(.href("\(app.pageURL)/changelog")) { "Changelog" }
                    a(.href("\(app.pageURL)/privacy")) { "Privacy Policy" }
                    a(.href("/contact/\(app.slug)"), .rel("nofollow")) {
                        "Contact Me About \(app.name)"
                    }
                }
                div(.class("app-description")) {
                    HTMLRaw(description)
                }
            }
        }
    }

    func changelog(request: Request) throws -> HTMLResponse {
        let app = try app(for: request)
        let title = "\(app.name) Changelog"
        let changelogs = app.changelogs.sorted { $0.releaseDate > $1.releaseDate }
        var dateFormat: Date.FormatStyle = .shortDate
        dateFormat.timeZone = .gmt
        return HTMLResponse {
            SitePage(
                title: title,
                metaDescription: "Full changelog for \(app.name).",
                siteMetadata: siteMetadata,
            ) {
                AppBackLink(app: app)
                h1 { title }
                for changelog in changelogs {
                    section {
                        h2 { changelog.version }
                        p(.class("metadata")) {
                            "Released "
                            time(HTMLAttribute(
                                name: "datetime",
                                value: changelog.releaseDate.formatted(.iso8601),
                            )) {
                                changelog.releaseDate.formatted(dateFormat)
                            }
                        }
                        HTMLRaw(MarkdownRenderer.render(changelog.content).contents)
                    }
                }
            }
        }
    }

    func privacy(request: Request) throws -> HTMLResponse {
        let app = try app(for: request)
        let title = "\(app.name) Privacy Policy"
        let policy = MarkdownRenderer.render(app.privacyPolicy).contents
        return HTMLResponse {
            SitePage(
                title: title,
                metaDescription: "Privacy policy for \(app.name).",
                canonicalURL: app.externalPrivacyPolicyURL,
                siteMetadata: siteMetadata,
            ) {
                AppBackLink(app: app)
                h1 { title }
                HTMLRaw(policy)
            }
        }
    }

    private func app(for request: Request) throws -> AppInfo {
        guard let slug = request.parameters.get("slug"), let app = AppCatalog.app(slug: slug) else {
            throw Abort(.notFound)
        }
        return app
    }
}

private struct AppBackLink: HTML, Sendable {
    let app: AppInfo

    var body: some HTML {
        p {
            a(.href(app.pageURL)) { "← Back to information about \(app.name)" }
        }
    }
}

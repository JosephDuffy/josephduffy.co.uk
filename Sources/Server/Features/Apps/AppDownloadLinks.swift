import Elementary
import Foundation

struct AppDownloadLinks: HTML, Sendable {
    let app: AppInfo
    let campaign: String

    var body: some HTML {
        div(.class("app-downloads")) {
            for platform in app.platforms {
                switch platform {
                case .iOS:
                    a(.href(storeURL(mediaType: "8"))) {
                        img(
                            .src("/images/app-store-download-badge.svg"),
                            .alt("Download \(app.name) on the App Store"),
                            .width(120),
                            .height(40),
                        )
                    }
                case .macOSAppStore:
                    a(.href(storeURL(mediaType: "12"))) {
                        img(
                            .src("/images/Download_on_the_Mac_App_Store_Badge_US-UK_RGB_blk_092917.svg"),
                            .alt("Download \(app.name) on the Mac App Store"),
                            .width(156),
                            .height(40),
                        )
                    }
                case .macOSDirect:
                    a(.href(app.downloadURL)) { "Download for macOS" }
                }
            }
            if let website = app.marketingWebsiteURL {
                a(.href(website)) { "Visit \(app.name) Website" }
            }
        }
    }

    private func storeURL(mediaType: String) -> String {
        guard var url = URLComponents(string: app.downloadURL) else {
            return app.downloadURL
        }
        url.queryItems = (url.queryItems ?? []) + [
            URLQueryItem(name: "pt", value: "96178896"),
            URLQueryItem(name: "ct", value: campaign),
            URLQueryItem(name: "mt", value: mediaType),
        ]
        return url.string ?? app.downloadURL
    }
}

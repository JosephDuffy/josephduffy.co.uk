import Foundation

public struct AppInfo: Equatable, Sendable {
    public enum Platform: String, Equatable, Sendable {
        case iOS
        case macOSAppStore = "macOS-appStore"
        case macOSDirect = "macOS-direct"
    }

    public var name: String
    public var slug: String
    public var platforms: [Platform]
    public var logoURL: String
    public var logoURLWebP: String?
    public var appID: String?
    public var appClipBundleIdentifier: String?
    public var shortDescription: String
    public var fullDescription: String
    public var downloadURL: String
    public var marketingWebsiteURL: String?
    public var tags: [String]
    public var changelogs: [AppChangelog]
    public var privacyPolicy: String
    public var externalPrivacyPolicyURL: String?

    var pageURL: String {
        "/apps/\(slug)"
    }
}

public struct AppChangelog: Equatable, Sendable {
    public var version: String
    public var releaseDate: Date
    public var content: String

    public init(version: String, releaseDate: Date, content: String) {
        self.version = version
        self.releaseDate = releaseDate
        self.content = content
    }
}

public struct AppReleaseEntry: Equatable, Sendable {
    public var title: String
    public var version: String
    public var date: Date
    public var content: String
    public var url: String
    public var slug: String
    public var tags: [String]
}

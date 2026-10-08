import Foundation

public struct SiteMetadata: Sendable, Hashable {
    public let baseURL: URL
    public let buildDate: Date
    public let buildCommit: BuildCommit

    public init(baseURL: URL, buildDate: Date, buildCommit: BuildCommit) {
        self.baseURL = baseURL
        self.buildDate = buildDate
        self.buildCommit = buildCommit
    }
}

public struct BuildCommit: Sendable, Hashable {
    public let hash: String
    public let isDirty: Bool

    public init(hash: String, isDirty: Bool) {
        self.hash = hash
        self.isDirty = isDirty
    }
}

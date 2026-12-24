import Foundation
import MetaCodable

public struct StaticPage: Equatable, Sendable {
    public let slug: String
    public let title: String
    public let metaDescription: String?
    public let robots: String?
    public let hasHeadingOne: Bool
    public let originalMarkdown: String
    public let contentHTML: String
    public let publishDate: Date?
    public let updateDate: Date?
    public let draft: Bool
    public var url: String {
        "/\(slug)"
    }

    var allowsIndexing: Bool {
        let directives = robots?.lowercased().split(separator: ",") ?? []
        return !directives.contains { directive in
            let name = directive.trimmingCharacters(in: .whitespacesAndNewlines)
            return name == "noindex" || name == "none"
        }
    }

    public var contentMarkdown: String {
        var markdown = originalMarkdown

        if !hasHeadingOne {
            markdown = "# \(title)\n\n" + markdown
        }

        return markdown
    }

    public init(
        slug: String,
        title: String,
        metaDescription: String?,
        robots: String? = nil,
        hasHeadingOne: Bool,
        contentMarkdown: String,
        contentHTML: String,
        publishDate: Date? = nil,
        updateDate: Date? = nil,
        draft: Bool = false,
    ) {
        self.slug = slug
        self.title = title
        self.metaDescription = metaDescription
        self.robots = robots
        self.hasHeadingOne = hasHeadingOne
        self.originalMarkdown = contentMarkdown
        self.contentHTML = contentHTML
        self.publishDate = publishDate
        self.updateDate = updateDate
        self.draft = draft
    }
}

@ConformDecodable
public struct StaticPageFrontmatter: Equatable, Sendable {
    public var title: String?
    public var description: String?
    public var robots: String?
    public var date: Date?
    public var updateDate: Date?
    @Default(ifMissing: false)
    public var draft: Bool

    public init(
        title: String?,
        description: String?,
        robots: String? = nil,
        date: Date?,
        updateDate: Date? = nil,
        draft: Bool = false,
    ) {
        self.title = title
        self.description = description
        self.robots = robots
        self.date = date
        self.updateDate = updateDate
        self.draft = draft
    }
}

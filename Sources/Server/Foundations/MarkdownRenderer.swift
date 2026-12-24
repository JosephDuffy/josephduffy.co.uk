import Foundation
import Markdown

public struct MarkdownRenderer: Sendable {
    public static func render(_ markdown: String, baseURL: URL? = nil) -> (contents: String, firstHeadingOneText: String?) {
        MarkdownRenderer().render(markdown, baseURL: baseURL)
    }

    public init() {}

    public func render(_ markdown: String, baseURL: URL? = nil) -> (contents: String, firstHeadingOneText: String?) {
        var document: Markup = Document(parsing: markdown)
        print(document.debugDescription())
        if let baseURL {
            document = MarkupURLRewriter.rewrite(document, baseURL: baseURL)
        }
        let modifiedDocument = document
            .replacingYouTubeInlinesWithHTMLEmbeds()
            .replacingAbbreviations()
            .replacingFootnoteLinks()
            .escapingHTML()
        // TODO: Rewrite inline attributes that match playgrounds to produce HTML

        var headingOne: Heading?
        var stack = Array(document.children)

        while !stack.isEmpty {
            let node = stack.removeFirst()
            if let heading = node as? Heading, heading.level == 1 {
                headingOne = heading
                break
            }

            stack.append(contentsOf: node.children)
        }

        let contents = HTMLFormatter.format(modifiedDocument, options: .parseAsides)
        return (contents, headingOne?.plainText)
    }
}

extension Markup {
    func replacingYouTubeInlinesWithHTMLEmbeds() -> Markup {
        YouTubeEmbedRewriter.rewrite(self)
    }

    func replacingAbbreviations() -> Markup {
        AbbreviationRewriter.rewrite(self)
    }

    func replacingFootnoteLinks() -> Markup {
        FootnoteLinksRewriter.rewrite(self)
    }

    func escapingHTML() -> Markup {
        EscapeHTMLRewriter.rewrite(self)
    }
}

public struct FootnoteLinksRewriter: MarkupRewriter {
    static func rewrite(_ markup: Markup) -> Markup {
        var rewriter = Self()
        return rewriter.visit(markup) ?? markup
    }

    private var footnoteLinks: Set<String> = []
    private var footnotes: [String: Paragraph] = [:]

    public mutating func defaultVisit(_ markup: any Markup) -> Markup? {
        var newChildren: [any Markup] = []

        for child in markup.children {
            if let text = child as? Text {
                let replacementMarkups = visitText(text)
                newChildren.append(contentsOf: replacementMarkups)
            } else if let markup = visit(child) {
                newChildren.append(markup)
            }
        }

        if markup.parent == nil, !footnotes.isEmpty {
            // This is the root; add the footnotes section if there are any footnote links.
            let footnoteListItems = footnotes.map { (id, paragraph) in
                let html = HTMLFormatter.format(paragraph)
                // TODO: Add link back to the source of the footnote.
                return """
                <li id="footnote-\(id)">\(html)</li>
                """
            }
            let footnoteSection = HTMLBlock("""
                <section class="footnotes">
                    <hr>
                    <ol>
                        \(footnoteListItems.joined(separator: "\n"))
                    </ol>
                </section>
                """)
            newChildren.append(footnoteSection)
        }

        return markup.withUncheckedChildren(newChildren)
    }

    public mutating func visitParagraph(_ paragraph: Paragraph) -> Markup? {
        // Top-level only for defining the footnote.
        guard paragraph.parent is Document else {
            return defaultVisit(paragraph)
        }
        guard let text = paragraph.child(at: 0) as? Text else {
            return defaultVisit(paragraph)
        }
        let footnoteRegex = /\[\^([a-z0-9]+)\]:\s*/
        guard
            let firstMatch = text.string.firstMatch(of: footnoteRegex),
            firstMatch.range.lowerBound == text.string.startIndex
        else {
            return defaultVisit(paragraph)
        }

        // Move to the footnote section.
        let footnoteId = String(firstMatch.output.1)
        var textWithoutPrefix = text
        textWithoutPrefix.string = String(
            text.string[firstMatch.range.upperBound ..< text.string.endIndex]
        )
        var paragraphWithoutPrefix = paragraph
        paragraphWithoutPrefix.replaceChildrenInRange(0 ..< 1, with: [textWithoutPrefix])
        footnotes[footnoteId] = paragraphWithoutPrefix
        return nil
    }

    private mutating func visitText(_ text: Text) -> [Markup] {
        var children: [InlineMarkup] = []

        let footnoteRegex = /\[\^([a-z0-9]+)\]/
        let matches = text.string.matches(of: footnoteRegex)

        guard !matches.isEmpty else {
            return [text]
        }

        if matches.first!.range.lowerBound > text.string.startIndex {
            var startIndex = text.string.startIndex

            for match in matches {
                let beforeMatch = String(text.string[startIndex ..< match.range.lowerBound])
                children.append(Text(beforeMatch))
                startIndex = match.range.upperBound

                let footnoteId = match.output.1
                footnoteLinks.insert(String(footnoteId))

                // TODO: Add an id to support linking back from the footnote.
                children.append(
                    Link(destination: "#footnote-\(footnoteId)", title: nil, [
                        InlineHTML("<sup>\(footnoteId)</sup>")
                    ])
                )
            }
            let remainingText = String(text.string[startIndex...])
            children.append(Text(remainingText))

            return children
        } else {
            // This is the actual footnote.
            return []
        }
    }
}

public struct EscapeHTMLRewriter: MarkupRewriter {
    public static func rewrite(_ markup: Markup) -> Markup {
        var rewriter = EscapeHTMLRewriter()
        return rewriter.visit(markup) ?? markup
    }

    public mutating func visitCodeBlock(_ codeBlock: CodeBlock) -> Markup? {
        var codeBlock = codeBlock
        codeBlock.code = escapeHTML(codeBlock.code)
        codeBlock.language = codeBlock.language.map(escapeAttribute)
        return codeBlock
    }

    public mutating func visitImage(_ image: Image) -> Markup? {
        var image = image
        image.source = image.source.map(escapeAttribute)
        image.title = image.title.map(escapeAttribute)
        return defaultVisit(image)
    }

    public mutating func visitInlineAttributes(_ attributes: InlineAttributes) -> Markup? {
        var attributes = attributes
        attributes.attributes = escapeAttribute(attributes.attributes)
        return defaultVisit(attributes)
    }

    public mutating func visitInlineCode(_ inlineCode: InlineCode) -> Markup? {
        var inlineCode = inlineCode
        inlineCode.code = escapeHTML(inlineCode.code)
        return inlineCode
    }

    public mutating func visitLink(_ link: Link) -> Markup? {
        var link = link
        link.destination = link.destination.map(escapeAttribute)
        link.title = link.title.map(escapeAttribute)
        return defaultVisit(link)
    }

    public mutating func visitSymbolLink(_ symbolLink: SymbolLink) -> Markup? {
        var symbolLink = symbolLink
        symbolLink.destination = symbolLink.destination.map(escapeHTML)
        return symbolLink
    }

    public mutating func visitText(_ text: Text) -> Markup? {
        var text = text
        text.string = escapeHTML(text.string)
        return text
    }

    private func escapeHTML(_ string: String) -> String {
        string
            .replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
    }

    private func escapeAttribute(_ string: String) -> String {
        escapeHTML(string)
            .replacingOccurrences(of: "\"", with: "&quot;")
            .replacingOccurrences(of: "'", with: "&#39;")
    }
}

public struct YouTubeEmbedRewriter: MarkupRewriter {
    static func rewrite(_ markup: Markup) -> Markup {
        var rewriter = Self()
        return rewriter.visit(markup) ?? markup
    }

    public mutating func visitInlineAttributes(_ attributes: InlineAttributes) -> Markup? {
        let decoder = JSONDecoder()
        decoder.allowsJSON5 = true
        decoder.assumesTopLevelDictionary = true
        let decodedAttributes = try? decoder.decode(
            YouTubeInlineAttributes.self,
            from: Data(attributes.attributes.utf8)
        )
        guard let decodedAttributes else {
            return defaultVisit(attributes)
        }
        guard let url = embedURL(for: decodedAttributes.youtube) else {
            print("Failed to get YouTube embed URL for \(decodedAttributes.youtube)")
            return defaultVisit(attributes)
        }
        let aspectRatio = decodedAttributes.aspectRatio ?? "16:9"
        let title = (attributes.child(at: 0) as? Text).map { "\($0.string) on YouTube" } ?? "YouTube video player"

        let width: Int
        let height: Int
        var classes = ["youtube-embed"]

        switch aspectRatio {
        case "16:9":
            width = 560
            height = 315
            classes.append("aspect-ratio-16-9")
        case "4:3":
            width = 560
            height = 420
            classes.append("aspect-ratio-4-3")
        default:
            print("Unsupported aspect ratio: \(aspectRatio). Defaulting to 16:9.")
            width = 560
            height = 315
            classes.append("aspect-ratio-16-9")
        }

        return HTMLBlock("""
                <iframe class="\(classes.joined(separator: " "))" width="\(width)" height="\(height)" src="\(url.absoluteString)" title="\(title)" allow="fullscreen"></iframe>
                """)
    }

    private func embedURL(for url: URL) -> URL? {
        guard url.host() == "www.youtube.com" else {
            return nil
        }

        if url.path().hasPrefix("/embed/") {
            return url.appending(queryItems: [URLQueryItem(name: "playsinline", value: "1")])
        }

        guard let urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: false) else {
            return nil
        }

        guard let videoId = urlComponents.queryItems?.first(where: { $0.name == "v" })?.value else {
            return nil
        }

        return URL(string: "/embed/\(videoId)", relativeTo: url)?
            .appending(queryItems: [URLQueryItem(name: "playsinline", value: "1")])
    }
}

private struct YouTubeInlineAttributes: Decodable {
    let youtube: URL
    let aspectRatio: String?
}

public struct AbbreviationRewriter: MarkupRewriter {
    static func rewrite(_ markup: Markup) -> Markup {
        var rewriter = Self()
        return rewriter.visit(markup) ?? markup
    }

    public mutating func visitInlineAttributes(_ attributes: InlineAttributes) -> Markup? {
        let decoder = JSONDecoder()
        decoder.allowsJSON5 = true
        decoder.assumesTopLevelDictionary = true
        let decodedAttributes = try? decoder.decode(
            AbbreviationInlineAttributes.self,
            from: Data(attributes.attributes.utf8)
        )
        guard let decodedAttributes else {
            return defaultVisit(attributes)
        }

        let shortening = (attributes.child(at: 0) as? Text)?.string ?? ""
        return HTMLBlock("""
            <abbr title="\(decodedAttributes.abbreviation)">\(shortening)</abbr>
        """)
    }
}

private struct AbbreviationInlineAttributes: Decodable {
    let abbreviation: String
}

private struct MarkupURLRewriter: MarkupRewriter {
    private let baseURL: URL

    static func rewrite(_ markup: Markup, baseURL: URL) -> Markup {
        var rewriter = Self(baseURL: baseURL)
        return rewriter.visit(markup) ?? markup
    }

    mutating func visitImage(_ image: Image) -> Markup? {
        var image = image
        image.source = image.source.map(absoluteURLString)
        return defaultVisit(image)
    }

    mutating func visitLink(_ link: Link) -> Markup? {
        var link = link
        link.destination = link.destination.map(absoluteURLString)
        return defaultVisit(link)
    }

    private func absoluteURLString(_ string: String) -> String {
        guard string.hasPrefix("/") else {
            return string
        }

        return URL(string: string, relativeTo: baseURL)?.absoluteURL.absoluteString ?? string
    }
}

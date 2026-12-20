import Foundation
@testable import Server
import XCTest
import XCTVapor

#if canImport(FoundationXML)
import FoundationXML
#endif

final class SitemapTests: XCTestCase {
    func testRouteReturnsNamespacedXMLWithEscapedLocations() async throws {
        let app = try await Application.make(.testing)
        addTeardownBlock {
            try await app.asyncShutdown()
        }

        let baseURL = try XCTUnwrap(URL(string: "https://example.com/"))
        try app.register(collection: SitemapController(
            baseURL: baseURL,
            pathProviders: [TestPaths()],
        ))

        try await app.test(.GET, "sitemap.xml") { response async throws in
            XCTAssertEqual(response.status, .ok)
            XCTAssertEqual(response.headers.contentType, .xml)

            let document = try XMLDocument(xmlString: String(buffer: response.body))
            let root = try XCTUnwrap(document.rootElement())
            XCTAssertEqual(root.name, "urlset")
            XCTAssertEqual(root.uri, "http://www.sitemaps.org/schemas/sitemap/0.9")
            let urls = root.elements(forName: "url")
            XCTAssertEqual(urls.map { $0.elements(forName: "loc").first?.stringValue }, [
                "https://example.com/posts",
                "https://example.com/posts?a=1&b=2",
            ])
            XCTAssertTrue(urls.allSatisfy { $0.elements(forName: "lastmod").isEmpty })
        }
    }

    func testOwnedAndBorrowedOutputPreserveXMLText() throws {
        let encoder = XMLSerializer(rootName: "text")
        let value = String(repeating: "a", count: 31) + "café\r\n&<>]]>"
        let bytes = try encoder.serialize(value)
        let owned = bytes.bytes.withUnsafeBytes { String(decoding: $0, as: UTF8.self) }
        let borrowed = try encoder.serialize(value) { bytes in
            bytes.withUnsafeBytes { String(decoding: $0, as: UTF8.self) }
        }

        XCTAssertEqual(owned, borrowed)
        let document = try XMLDocument(xmlString: borrowed)
        XCTAssertEqual(document.rootElement()?.stringValue, value)
    }

    func testRejectsCharactersForbiddenByXML() {
        let encoder = XMLSerializer(rootName: "text")
        let prefix = String(repeating: "a", count: 31)
        for character in ["\u{0}", "\u{1F}", "\u{FFFE}", "\u{FFFF}"] {
            XCTAssertThrowsError(try encoder.serialize(prefix + character).count)
        }
    }

    private struct TestPaths: StaticPathsProvider {
        func getStaticPaths() async -> [String] {
            ["posts", "posts?a=1&b=2"]
        }
    }
}

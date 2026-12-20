import Foundation
import Vapor

public protocol StaticPathsProvider: Sendable {
    func getStaticPaths() async -> [String]
}

public struct SitemapController: RouteCollection, Sendable {
    private let baseURL: URL
    private let pathProviders: [any StaticPathsProvider]

    public init(baseURL: URL, pathProviders: [any StaticPathsProvider]) {
        self.baseURL = baseURL
        self.pathProviders = pathProviders
    }

    public func boot(routes: RoutesBuilder) {
        routes.get("sitemap.xml", use: sitemap)
    }

    func sitemap(request: Request) async throws -> Response {
        var entries: [Sitemap.Entry] = []
        for pathProvider in pathProviders {
            for path in await pathProvider.getStaticPaths() {
                entries.append(.init(
                    location: URL(string: path, relativeTo: baseURL)?.absoluteString
                        ?? baseURL.appending(path: path).absoluteString,
                    lastModified: nil,
                ))
            }
        }

        let encoder = XMLSerializer(
            rootName: "urlset",
            defaultNamespace: "http://www.sitemaps.org/schemas/sitemap/0.9",
        )
        let body = try encoder.serialize(Sitemap(entries: entries)) { bytes in
            var buffer = ByteBufferAllocator().buffer(capacity: bytes.byteCount)
            buffer.writeBytes(bytes)
            return Response.Body(buffer: buffer)
        }

        let response = Response(status: .ok, body: body)
        response.headers.contentType = .xml
        return response
    }
}

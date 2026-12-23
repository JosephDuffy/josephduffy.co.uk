import Elementary
public import Vapor
import VaporElementary

public struct CustomErrorMiddleware: AsyncMiddleware {
    private let siteMetadata: SiteMetadata

    public init(siteMetadata: SiteMetadata) {
        self.siteMetadata = siteMetadata
    }

    public func respond(to request: Request, chainingTo next: AsyncResponder) async throws -> Response {
        do {
            return try await next.respond(to: request)
        } catch let abort as AbortError {
            let title = "\(abort.status.code) \(abort.status.reasonPhrase)"
            let htmlResponse = HTMLResponse {
                SitePage(
                    title: title,
                    siteMetadata: siteMetadata
                ) {
                    h1 {
                        title
                    }
                }
            }
            return try await htmlResponse.encodeResponse(status: abort.status, for: request)
        } catch {
            throw error
        }
    }
}

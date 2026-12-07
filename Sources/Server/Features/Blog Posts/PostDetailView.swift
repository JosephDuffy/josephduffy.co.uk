import Elementary
import Foundation

public struct PostDetailView: HTML, Sendable {
    let post: BlogPost

    public var body: some HTML {
        article {
            h1 { post.title }
            div(.class("metadata")) {
                div(.class("metadata-row")) {
                    "Published: "
                    time(
                        HTMLAttribute(
                            name: "datetime",
                            value: post.publishDate.formatted(.iso8601),
                        )
                    ) {
                        "\(post.publishDate.formatted(.shortDate))"
                    }
                }

                if let updateDate = post.updateDate {
                    div(.class("metadata-row")) {
                        "Updated: "
                        time(
                            HTMLAttribute(
                                name: "datetime",
                                value: updateDate.formatted(.iso8601),
                            )
                        ) {
                            "\(updateDate.formatted(.shortDate))"
                        }
                    }
                }
            }
            HTMLRaw(post.contentHTML)
        }
    }
}

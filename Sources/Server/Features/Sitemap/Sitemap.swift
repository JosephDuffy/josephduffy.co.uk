import Serialization

@CommonSerializable
struct Sitemap {
    @CommonSerializable
    struct Entry {
        @SerializedName("loc")
        let location: String

        @SerializedName("lastmod")
        let lastModified: String?
    }

    @SerializedName("url")
    let entries: [Entry]
}

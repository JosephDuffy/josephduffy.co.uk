import Elementary

struct AppIcon: HTML, Sendable {
    let app: AppInfo

    var body: some HTML {
        picture(.class("app-icon")) {
            if let webP = app.logoURLWebP {
                source(
                    HTMLAttribute(name: "srcset", value: webP),
                    HTMLAttribute(name: "type", value: "image/webp"),
                )
            }
            img(.src(app.logoURL), .alt(""), .width(80), .height(80))
        }
    }
}

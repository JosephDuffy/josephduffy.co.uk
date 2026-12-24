import DateMacro
import Foundation

public enum AppCatalog {
    public static let all: [AppInfo] = [
        AppInfo(
            name: "Overamped",
            slug: "overamped",
            platforms: [.iOS],
            logoURL: "/images/overamped/App-Icon-384.png",
            logoURLWebP: "/images/overamped/App-Icon-384.webp",
            appID: "1573901090",
            appClipBundleIdentifier: nil,
            shortDescription: "Overamped is a Safari Extension that redirects AMP and Yandex Turbo pages to their canonical versions, no matter how the page was opened.",
            fullDescription: #"""
            Overamped is a Safari Web Extension that redirects AMP and Yandex Turbo to their canonical equivalents. It can do this from search results including Google, Yahoo JAPAN!, and Yandex, or from any other source such as links opened from apps, received via Messages, or on any webpage.

            ## How it Works

            The Overamped app provides a Safari Web Extension. It interacts with webpages in Safari and redirects AMP and Yandex Turbo pages.

            Any AMP pages found in search results will be replaced with the canonical version of the linked website, exactly as they would be if you searched using a tablet or laptop.

            When opening a link from a search result, any website, or any app Overamped will find and redirect to the canonical version automatically. This means it will work with all AMP and Yandex Turbo pages no matter how the page is opened.

            ## Redirect AMP in Search Results

            Overamped automatically finds search results in Google and Yahoo! JAPAN that point to AMP pages and Yandex search results that point to Yandex Turbo. All of these links are update them to point to their canonical version automatically.

            ## Redirect Any AMP Link

            All AMP links opened by Safari will be redirected, including those found on websites or opened from native apps.

            ## Open Native Apps

            If you have the native app installed for a website that is redirected Overamped will automatically open the native app rather than the website.

            ## Safari History

            Websites redirected by Overamped won&apos;t appear in your history and going back or forward will never load the AMP or Yandex Turbo page.

            ## Disable Overamped for Specific Websites

            If you prefer the AMP or Yandex Turbo version of a website you can disable Overamped for any websites you choose.

            ## Statistics

            Overamped can display statistics, including how many AMP results have been found and how many redirections Overamped has performed. All statistics are collected and remain exclusively on-device.
            """#,
            downloadURL: "https://apps.apple.com/app/apple-store/id1573901090",
            marketingWebsiteURL: "https://overamped.app",
            tags: ["overamped"],
            changelogs: [
                AppChangelog(
                    version: "1.0",
                    releaseDate: #date("2021-09-20T19:28:00Z", format: .iso8601),
                    content: "Initial release",
                ),
                AppChangelog(
                    version: "1.0.1",
                    releaseDate: #date("2021-09-27T20:46:00Z", format: .iso8601),
                    content: #"""
                    Thank you to everyone that has downloaded Overamped! More features are planned for the future.

                    The source code of Overamped is now available on GitHub! You can find the link in the About tab.

                    This build also fixes some bugs:

                    - Fix showing “Overamped” in place of “Safari” in installation instructions
                    - Prevent infinite redirections to student.si and thehustle.co
                    """#,
                ),
                AppChangelog(
                    version: "1.0.2",
                    releaseDate: #date("2021-09-30T21:14:00Z", format: .iso8601),
                    content: #"""
                    Thank you to everyone that has downloaded Overamped!

                    The release is a hotfix for changes to Google image searches. Clicking links will no longer open the AMP popover and the AMP popover should be removed from the bottom of the screen

                    More features are being worked on.
                    """#,
                ),
                AppChangelog(
                    version: "1.0.3",
                    releaseDate: #date("2021-11-20T20:15:00Z", format: .iso8601),
                    content: #"""
                    This update includes a change that will hopefully prevent all recursive redirects, e.g. when a website automatically redirects to the AMP version. Unfortunately it's not possible to prevent the redirection to the AMP version but this fix should prevent the page repeatedly reloading.

                    A bug has also been fixed that would cause AMP Google News articles loaded after scrolling to the bottom to not be redirected.
                    """#,
                ),
                AppChangelog(
                    version: "1.1.0",
                    releaseDate: #date("2022-02-07T10:03:00Z", format: .iso8601),
                    content: #"""
                    A new option in the Settings allows for a notification to be posted whenever Overamped redirects an AMP or Yandex Turbo page in Safari.

                    A new screen has been added under Advanced Statistics that displays each event that has occurred and allows for the deletion of individual events.

                    The permissions model has been simplified. The "Other Websites" will now be the only option shown when first installing the extension.
                    """#,
                ),
                AppChangelog(
                    version: "1.2.0",
                    releaseDate: #date("2022-06-08T14:40:00Z", format: .iso8601),
                    content: #"""
                    Support for the Overamped Install Checker has been added, enabling a method of automatically checking if the Safari Extension is enabled and setup correctly.

                    The new install checker can be found in the About tab.
                    """#,
                ),
                AppChangelog(
                    version: "1.2.1",
                    releaseDate: #date("2022-08-10T12:28:12Z", format: .iso8601),
                    content: #"""
                    - Fixed an issue that can occur on newer versions of Safari on Google Images
                    - Improved layout of popover on larger screens
                    """#,
                ),
            ],
            privacyPolicy: #"""
            Overamped does not collect, share, or sell any of your personal data, including what you search or any pages you open. All redirections occur on-device without contacting any external services or websites.

            All settings stored by the extension are kept on-device and only used to support the features they belong to.
            """#,
            externalPrivacyPolicyURL: "https://overamped.app/privacy",
        ),
        AppInfo(
            name: "Four Squares",
            slug: "four-squares",
            platforms: [.iOS, .macOSAppStore],
            logoURL: "/images/four-squares/icon.svg",
            logoURLWebP: nil,
            appID: "982796319",
            appClipBundleIdentifier: "net.yetii.Four-Squares.Clip",
            shortDescription: "Four Squares is a game of memory, skill, and concentration available for iOS, iPadOS, and macOS. Watch what happens each turn and replay what you see.",
            fullDescription: #"""
            Four Squares is a game of memory, skill, and concentration. Watch
            what happens each turn and repeat what you see. Each time you
            successfully repeat the sequence it is lengthened, the speed
            increases, and your thinking time is shortened. Keep practising,
            work your way up the leaderboards, and challenge your friends.

            ## 3 Game Modes

            Four Squares features 3 different game modes to challenge you in
            unique ways. Each game mode can be played with easy, normal, or hard
            difficulty.

            ### Endless

            Endless is the classic mode that gives you a single life to repeat
            the longest sequence you can. One wrong move and it's game over!

            ### Time Attack

            Time Attack mode gives you 30 seconds to repeat the longest sequence
            you can. Every correct sequence will win you some more time, but
            every wrong move will lose you time so don't rush!

            ### Speedrun

            Speedrun mode gives you 3 lives to reach a sequence of 10 in the
            quickest time. You'll lose a life with each wrong move, but the
            timer doesn't stop so find the right balance of speed and accuracy.

            ## Customisation

            With 9 themes and 6 sound packs Four Squares allows you to customise
            the experience to your heart's content.

            ## Save, Sync, and Replay

            Each game you complete is saved and backed up to iCloud. You can
            view completed games on any iOS, iPadOS, or macOS device and choose
            to play the same sequence to get the best score.

            ## Automatic Pausing

            When interruptions occur, such as phone call or replying to a text,
            Four Squares will automatically pause the game and allow you to
            resume where you left off.

            ## Leaderboards

            Game Center integration provides leaderboards that let you compare
            your score to friends and other players worldwide.
            """#,
            downloadURL: "https://apps.apple.com/app/apple-store/id982796319",
            marketingWebsiteURL: nil,
            tags: ["four-squares"],
            changelogs: [
                AppChangelog(
                    version: "2.1",
                    releaseDate: #date("2021-04-29T00:00:00Z", format: .iso8601),
                    content: "Four Squares 2.1 adds support for manually uploading completed games to iCloud, including games completed in Four Squares 1.0. Games completed in Four Squares 1.0 can also now be deleted.",
                ),
                AppChangelog(
                    version: "2.0",
                    releaseDate: #date("2021-04-26T00:00:00Z", format: .iso8601),
                    content: #"""
                    Four Squares 2.0 is a huge update bringing new modes, customisations, features, and an overhauled UI.

                    # New Modes

                    In Time Attack mode you start with only 30 seconds on the clock. Every pattern you get right will add 3 more seconds to the clock. How long can keep going?

                    Speedrun mode gives you 3 lives to try and reach of sequence of 10 in the fastest time.

                    # New Customisations

                    Old and new themes are available, along with brand new sound packs.

                    Existing themes have been updated to better support both light and dark mode.

                    # Brand New UI

                    The UI has been reworked to make customisation easier and support more platforms. Look out for a macOS app in the near future!

                    # Completed Games

                    Each game you play is now saved and can be viewed in the app.

                    You can even choose to play the same sequence to keep working on your high score!

                    # App Clip

                    Four Squares now includes an App Clip, so you can share a completed game with a friend and they can try to beat your score without having to install the app.
                    """#,
                ),
                AppChangelog(
                    version: "1.0",
                    releaseDate: #date("2015-04-14T00:00:00Z", format: .iso8601),
                    content: "- Initial release",
                ),
            ],
            privacyPolicy: #"""
            Four Squares does not collect or transmit any user data.

            ## RevenueCat

            Four Squares utilises [RevenueCat](https://www.revenuecat.com/) to support in-app purchases. Anonymous user IDs are used to unlock in-app purchases. Nothing that can be used to identify individual users is used.
            """#,
            externalPrivacyPolicyURL: "https://foursquares.app/privacy",
        ),
        AppInfo(
            name: "Scanula",
            slug: "scanula",
            platforms: [.iOS],
            logoURL: "/images/scanula/icon.png",
            logoURLWebP: nil,
            appID: "1063048919",
            appClipBundleIdentifier: nil,
            shortDescription: "Scanula is a clean, modern, and fast QR, data matrix, and barcode scanner.",
            fullDescription: #"""
            Scanula is a clean, modern, and fast QR code, data matrix, and barcode scanner. There are 3 ways of detecting QR codes:

            - Use the Scan tab and point the device’s camera at a QR code
            - Tap the photos icon on the top right and of the Scan tab and pick a photo from your photo library
            - Use the share sheet with a URL, webpage, or image, and choose the "Scan for QR Codes" action

            When using the camera Scanula will also detect barcodes, data matrices, and many other scannable codes. Scan results show detailed information about the scanned object and is customised for various types of scanned content, such as displaying a scanned location on a map, getting the balance of a bitcoin address, or showing the details of a contact card.

            All information can be easily shared using the built-in share sheet, or by generating a QR code. If your device supports handoff you can easily open URLs on a Mac or another iOS device.

            Scanula also makes it easy to find, share, and view previous scan results from the History tab, which displays scan results in reverse scan-date order and can be easily filtered by type of object scanned and by assigning favourites.

            Features:

            - Scan QR codes via:
              - The camera
              - Saved images
              - Any shareable URL or image, including in Safari - Scan a webpage for QR codes
            - Scan and detect over 10 different object types, including:
              - URLs
              - Bitcoin Addresses
              - Locations
              - Contact Cards
              - Calendar Events
              - Barcodes
              - WiFi Access Points
            - Share scanned objects using the built-in share sheet
            - Quickly scan using the camera, or via a saved photo or screenshot, directly from the home screen using Quick Actions via 3D Touch
            - Handoff Support - Scan a URL on your iOS device and load the URL on your Mac
            """#,
            downloadURL: "https://apps.apple.com/app/apple-store/id1063048919",
            marketingWebsiteURL: nil,
            tags: ["scanula"],
            changelogs: [
                AppChangelog(
                    version: "1.2.0",
                    releaseDate: #date("2021-06-06T00:00:00Z", format: .iso8601),
                    content: #"""
                    Version 1.2 of Scanula provides better integration with system features, improvements to existing feature, and a few bug fixes.

                    - Support for system dark mode
                    - Support long press to preview scans
                    - Improved UI on iPads
                    - Use system icons
                    - Adding a scanned calendar to the system calendar will now add all fields from the iCal object
                    - Improved handling of sms: URLs
                    - Fix changing brightness when viewing a generated barcode
                    - Fix action extensions sometimes not showing results
                    - Various small bug fixes and UI improvements
                    """#,
                ),
                AppChangelog(
                    version: "1.1.2",
                    releaseDate: #date("2018-05-06T00:00:00Z", format: .iso8601),
                    content: #"""
                    Version 1.1.2 improves the reliability of animating the screen brightness when viewing QR codes.

                    Thank you for using Scanula!
                    """#,
                ),
                AppChangelog(
                    version: "1.1.1",
                    releaseDate: #date("2018-04-26T00:00:00Z", format: .iso8601),
                    content: #"""
                    Version 1.1.1 addresses an issue that may cause the camera to appear blank on certain devices.

                    Thank you for using Scanula!
                    """#,
                ),
                AppChangelog(
                    version: "1.1",
                    releaseDate: #date("2018-01-22T00:00:00Z", format: .iso8601),
                    content: #"""
                    Version 1.1 updates Scanula to utilise some of the latest iOS features.

                    - iPhone X support

                    - Haptic feedback when the camera detects an object

                    - When viewing a QR code in full screen the brightness change is animated
                    """#,
                ),
                AppChangelog(
                    version: "1.0",
                    releaseDate: #date("2016-04-04T00:00:00Z", format: .iso8601),
                    content: "- Initial release",
                ),
            ],
            privacyPolicy: "As of Scanula 1.2 no data is collected.",
            externalPrivacyPolicyURL: nil,
        ),
        AppInfo(
            name: "Nevis",
            slug: "nevis",
            platforms: [.macOSDirect],
            logoURL: "/images/nevis/square-icon.png",
            logoURLWebP: nil,
            appID: nil,
            appClipBundleIdentifier: nil,
            shortDescription: #"""
            Find and install applications found in DMGs and ZIPs.

            Configurable to watch directories, ask before performing actions, moving used files to trash, and is completely free to try.
            """#,
            fullDescription: #"""
            ## Works in the background

            Nevis lives in your status bar, running in the background and watching the folders you've setup.

            ## Manually process files

            Files can be manually dragged and dropped on to the status bar icon or tab bar icon to be processed.

            ## You're in control

            Configuration options enable having Nevis ask you prior to performing any actions, or it can perform all actions automatically without your intervention.

            ## Automatic cleanup

            Once a file has been processed it will automatically be moved to the Bin, helping prevent your Downloads folder from getting clogged up.
            """#,
            downloadURL: "https://download.nevis.app/Nevis.zip",
            marketingWebsiteURL: "https://nevis.app",
            tags: ["nevis"],
            changelogs: [
                AppChangelog(
                    version: "1.0.0",
                    releaseDate: #date("2020-11-15T00:00:00Z", format: .iso8601),
                    content: "Initial Release",
                ),
                AppChangelog(
                    version: "1.0.1",
                    releaseDate: #date("2020-11-15T00:00:00Z", format: .iso8601),
                    content: #"""
                    - Improve handling of watch folder
                    - Improve notification text when an error occurs
                    """#,
                ),
                AppChangelog(
                    version: "1.1.0",
                    releaseDate: #date("2020-11-29T00:00:00Z", format: .iso8601),
                    content: #"""
                    - Add support for opening PKGs, including PKGs inside ZIPs and DMGs
                    - Improve detection of downloaded files
                    - Ensure app is brought forward when opening from status bar icon
                    - Fix handling of DMGs if Nevis is force quit and reopened
                    """#,
                ),
            ],
            privacyPolicy: "Nevis does not track, store, or share any of your data.",
            externalPrivacyPolicyURL: nil,
        ),
        AppInfo(
            name: "Gathered",
            slug: "gathered",
            platforms: [.iOS],
            logoURL: "/images/gathered/icon.svg",
            logoURLWebP: nil,
            appID: "929726748",
            appClipBundleIdentifier: nil,
            shortDescription: "Gathered makes it easy to view, record, and share over 20 data sources available on iOS and iPadOS devices, including the GPS, accelerometer, and magnetometer.",
            fullDescription: #"""
            Gathered is an app to help you monitor, record, and export information from your iOS device. If you've ever wondered what sensors your device possesses, what information can be determined from them, or what an app can know about your device, then Gathered is for you.

            <div class="screenshots">
              <a href="/images/gathered/screenshots/en-1-Introduction.png">
                <img src="/images/gathered/screenshots/en-1-Introduction.png" width="210" height="466" alt="View Sensors and Metadata. Supports over 20 data sources.">
              </a>
              <a href="/images/gathered/screenshots/en-2-Record Data.png">
                <img src="/images/gathered/screenshots/en-2-Record Data.png" width="210" height="466" alt="Record Data. Record as many or as few data sources as needed.">
              </a>
              <a href="/images/gathered/screenshots/en-3-Export.png">
                <img src="/images/gathered/screenshots/en-3-Export.png" width="210" height="466" alt="Export Recordings. Suppports CSV and JSON.">
              </a>
              <a href="/images/gathered/screenshots/en-4-Data Sources.png">
                <img src="/images/gathered/screenshots/en-4-Data Sources.png" width="210" height="466" alt="Customise Data Sources. Enable and reorder however you need.">
              </a>
              <a href="/images/gathered/screenshots/en-5-Copy Values.png">
                <img src="/images/gathered/screenshots/en-5-Copy Values.png" width="210" height="466" alt="Quickly Copy Values. Copy raw or formatted values.">
              </a>
              <a href="/images/gathered/screenshots/Apple Watch Ultra 3 Gathered Screenshot.png">
                <img src="/images/gathered/screenshots/Apple Watch Ultra 3 Gathered Screenshot.png" width="211" height="257" alt="View data sources on Apple Watch">
              </a>
            </div>

            Gathered offers a fast and simple interface to monitor, record, and export all of the data your device offers. All features are offered for free with the option to pay to remove adverts. With Gathered you can:

            - Monitor data sources in real-time
            - Easily copy values
            - Record the data from every data source
              - View previous recordings
              - Export via Document Picker
              - Share via standard Share Sheet
              - Drag-and-drop support on iPads
              - Copy using iTunes File Sharing
              - Pick between exporting to JSON or CSV
            - Easily enable, disable, and reorder the data sources being displayed or recorded
            - Adjustable update frequency (0.1 - 120 seconds)
            - Portrait and landscape support

            Gathered features over 20 data sources (where available), including:

            - GPS
            - WiFi
            - Microphone
            - Thermal State
            - Cell Radio
            - Advertising
            - Authentication
            - Memory (RAM)
            - Barometer (altitude and pressure)
            - Accelerometer
            - Storage
            - Gyroscope
            - Magnetometer (compass)
            - Apple Watch Accelerometer
            - Bluetooth
            - Battery
            - The screen
            - The device itself
            - Proximity
            """#,
            downloadURL: "https://apps.apple.com/app/apple-store/id929726748",
            marketingWebsiteURL: nil,
            tags: ["gathered"],
            changelogs: [
                AppChangelog(
                    version: "1.4.0",
                    releaseDate: #date("2025-12-06T00:00:00Z", format: .iso8601),
                    content: #"""
                    Gathered 1.4 brings support for the latest OSes, including fixes and a UI update.

                    It also provides a new data source: Thermal State.
                    """#,
                ),
                AppChangelog(
                    version: "1.3.0",
                    releaseDate: #date("2018-03-11T00:00:00Z", format: .iso8601),
                    content: #"""
                    Gathered 1.3 adds 2 new data sources, app-wide improvements, and support for various features added in recent versions of iOS:

                    - Adds Advertising and Authentication data sources
                    - Data sources can now be reordered
                    - Values can now be copied by tapping the cell
                    - Adds support for iPhone X
                    - Improves layout on iPads
                    - Adds drag and drop support for recordings on iPads running iOS 11 or newer
                    - Altimeter's "Relative Altitude" value can be reset to zero by tapping the cell
                    - Adds "Speed (estimated)" to GPS data source
                    - A "Start Recording" Quick Action has been added to the home screen icon
                    - Recordings will now always use the update frequency set in the Settings tab
                    - Fixes some exported CSV files being invalid
                    - Fixes the Microphone data source pausing other audio
                    - Fixes a crash that may occur when stopping a recording
                    """#,
                ),
                AppChangelog(
                    version: "1.2.0",
                    releaseDate: #date("2016-10-18T00:00:00Z", format: .iso8601),
                    content: #"""
                    - Fixed bug in iOS 10 preventing exporting recording to CSV
                    - Updated Microphone data source to not pause audio from other apps
                    - Added link in Settings to the permission settings for Gathered, allowing for easy toggling of permissions
                    - Updated versions of frameworks
                    - Fully removed iAds, relying on only AdMob for adverts
                    - Replaced Device’s "Headphones Attached" with "Audio Output Method"
                    """#,
                ),
                AppChangelog(
                    version: "1.1.1",
                    releaseDate: #date("2016-05-05T00:00:00Z", format: .iso8601),
                    content: #"""
                    # Additions

                    - Recordings can now be exported to JSON and CSV (this includes those recorded on older versions of Gathered)
                    - Added analytics to help aid future development

                    # Fixes

                    - Fixed "Thank you for your support! ☺️" line in Settings after buying all In App Purchases having a disclosure indicator
                    - Fixed GPS data source crashing on iOS 7
                    - Fixed In App Purchase related rows on the Settings tab not being refreshed after moving away from the Settings screen

                    # Changes

                    - When a recording is exported to a file, the file name has "Gathered-Recording-" prepended to it now
                    """#,
                ),
                AppChangelog(
                    version: "1.1.0",
                    releaseDate: #date("2016-02-29T00:00:00Z", format: .iso8601),
                    content: #"""
                    # Recording

                    You can now record all of the data sources using the new Record tab. Recorded data can be exported in multiple ways:

                    - Save to another app using the Document Picker (iOS 8+ only)
                    - Share using the share extension
                    - Manually copy the file using iTunes File Sharing

                    # Bug Fixes and Improvements

                    Various bugs have been destroyed and other small improvements have been made, including:

                    - The core functionality of Gathered has been rewritten, and is now faster, more stable, and allows each of the data sources to be recorded
                    - Improved the handling of updating the values with the "Update While Scrolling" option enabled - the table should no longer "jump" while scrolling
                    - The "Data Sources" tab has been renamed to "Monitor" to better reflect its use
                    - Added check for whether the device supports Touch ID under the Device data source
                    - Fixed a bug causing adverts to not be displayed in some situations
                    - Fixed a crash that would sometimes occur when using the microphone sensor
                    - Improved reliability of Cell Radio data source when switching carriers
                    - Improved reliability and freshness of data of the GPS data source
                    - Improved accessibility of the Monitor tab
                    - Various other little bug fixes
                    - Adverts are now shown on all tabs
                    - The Update Frequency input will now update the "Second(s)" suffix as you type
                    """#,
                ),
                AppChangelog(
                    version: "1.0.1",
                    releaseDate: #date("2015-11-12T00:00:00Z", format: .iso8601),
                    content: #"""
                    - Removed the Location and Device tabs
                    - Moved the Settings screen to its own tab
                    - Removed the "Disable Device Sleep" option (at Apple's request)
                    - Gathered will now remember which tab you had selected and if you were editing, even when you leave the app closed for a long time
                    - Improved reliability of purchasing and restoring in-app purchases
                    - Fixed multiple crashes on the Settings screen on iOS 7, including:

                    - Restoring or purchasing in-app purchases
                    - Tapping on Rate Gathered on iTunes, Feedback, or Privacy Policy

                    - Improvements and fixes for iOS 9
                    - Reduced app size
                    - Improved layout of alert to choose how to view a Twitter profile from the About screen
                    - Lots of other little behind the scenes fixes to make Gathered faster and more stable
                    """#,
                ),
                AppChangelog(
                    version: "1.0",
                    releaseDate: #date("2015-01-23T00:00:00Z", format: .iso8601),
                    content: "- Initial release",
                ),
            ],
            privacyPolicy: #"""
            Gathered uses [TelemetryDeck](https://telemetrydeck.com/) to collect anonymous analytics about app usage. This includes:

            - Which data sources are used
            - When a recording is started and stopped
            - Screen views
            - When settings are modified

            This information is used to learn which features to focus my time on. No personally identifiable information is collected.

            - Gathered 1.4.0 uses the TelemetryDeck 2.9.4 SDK.

            ## AdMob

            AdMob network is used to provide adverts within Gathered. AdMob adverts are provided Google. For more information visit [Google's help page](http://www.google.com/policies/privacy/partners/). Gathered does not share your location with AdMob.

            - Gathered 1.3.0 uses the AdMob 7.29.0 SDK.
            - Gathered 1.4.0 uses the AdMob 12.3.0 SDK.
            """#,
            externalPrivacyPolicyURL: nil,
        ),
        AppInfo(
            name: "pastelghouls",
            slug: "pastelghouls",
            platforms: [.iOS],
            logoURL: "/images/pastelghouls/icon.png",
            logoURLWebP: nil,
            appID: "1165855586",
            appClipBundleIdentifier: nil,
            shortDescription: "6 ghoulish stickers!",
            fullDescription: "Add some pastel ghoulishness to your iMessages! Happy Halloween!",
            downloadURL: "https://apps.apple.com/app/apple-store/id1165855586",
            marketingWebsiteURL: nil,
            tags: ["pastelghouls"],
            changelogs: [
                AppChangelog(
                    version: "1.0",
                    releaseDate: #date("2016-10-19T00:00:00Z", format: .iso8601),
                    content: "- Initial release",
                ),
                AppChangelog(
                    version: "1.0.1",
                    releaseDate: #date("2022-01-16T00:00:00Z", format: .iso8601),
                    content: "Support for the latest versions of iOS, better accessibility for the Vampire sticker.",
                ),
            ],
            privacyPolicy: "pastelghouls does not collect any data.",
            externalPrivacyPolicyURL: nil,
        ),
    ]

    public static func app(slug: String) -> AppInfo? {
        all.first { $0.slug == slug }
    }

    public static var releaseEntries: [AppReleaseEntry] {
        all.flatMap { app in
            app.changelogs.map { changelog in
                AppReleaseEntry(
                    title: "\(app.name) version \(changelog.version)",
                    version: changelog.version,
                    date: changelog.releaseDate,
                    content: changelog.content,
                    url: "/apps/\(app.slug)/changelog",
                    slug: app.slug,
                    tags: [app.slug]
                )
            }
        }
    }
}

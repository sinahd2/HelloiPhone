# Hello iPhone

A starter SwiftUI app with two tabs:
- **Home:** a greeting, a name field, and a tap counter with animation and haptics.
- **To-Do:** add items, tap to check them off, swipe left to delete. Items are kept in memory only and reset when the app restarts.

## Files
| Path | What it is |
|---|---|
| `project.yml` | XcodeGen spec. It is the source of the Xcode project. |
| `Sources/HelloiPhoneApp.swift` | App entry point |
| `Sources/ContentView.swift` | All the screens |
| `Assets.xcassets` | App icon and accent color. The icon is empty for now. |
| `HelloiPhone.xcodeproj` | Generated. Rebuild it with `xcodegen generate` after you add or rename files. |

## Run it

**In Xcode:** open `HelloiPhone.xcodeproj`, pick an iPhone simulator at the top, and press ▶.

**From Terminal:**
```sh
xcodegen generate
xcodebuild -project HelloiPhone.xcodeproj -scheme HelloiPhone \
  -destination 'platform=iOS Simulator,name=iPhone 17' build
```

## Put it on your own iPhone (free Apple ID)
1. Xcode → Settings → Accounts → add your Apple ID.
2. Open the project, select the **HelloiPhone** target → **Signing & Capabilities**, and choose your Personal Team.
3. Change the Bundle Identifier from `com.example.HelloiPhone` to something unique, such as `com.<yourname>.HelloiPhone`. Change it in `project.yml` too, so the next `xcodegen generate` keeps it.
4. Plug in your iPhone, select it as the run destination, and press ▶.
5. On the phone, turn on **Settings → Privacy & Security → Developer Mode**. Then trust your developer profile under **Settings → General → VPN & Device Management**.

Apps signed with a free account stop launching after 7 days. Press ▶ again to reinstall. The paid Apple Developer Program ($99/yr) removes that limit and adds TestFlight and App Store distribution.

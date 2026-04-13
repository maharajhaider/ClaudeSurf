import Cocoa
import SafariServices

@main
class AppDelegate: NSObject, NSApplicationDelegate {

    static func main() {
        let app = NSApplication.shared
        let delegate = AppDelegate()
        app.delegate = delegate
        app.run()
    }

    var window: NSWindow!

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        let vc = ViewController()
        window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 480, height: 200),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        window.title = "ClaudeSurf"
        window.contentViewController = vc
        window.center()
        window.makeKeyAndOrderFront(nil)

        SFSafariExtensionManager.getStateOfSafariExtension(
            withIdentifier: "com.maharajhaider.claudesurf.extension"
        ) { state, _ in
            DispatchQueue.main.async {
                vc.updateStatus(enabled: state?.isEnabled ?? false)
            }
        }
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

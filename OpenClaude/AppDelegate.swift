import Cocoa
import SafariServices

@main
class AppDelegate: NSObject, NSApplicationDelegate {

    func applicationDidFinishLaunching(_ aNotification: Notification) {
        SFSafariExtensionManager.getStateOfSafariExtension(
            withIdentifier: "com.maharajhaider.openclaude.extension"
        ) { state, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Error getting extension state: \(error)")
                    return
                }
                if let state = state {
                    NSApp.windows.first?.contentViewController?.representedObject = state
                }
            }
        }
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

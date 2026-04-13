import Cocoa
import SafariServices

class ViewController: NSViewController {

    @IBOutlet var statusLabel: NSTextField!
    @IBOutlet var openSafariPrefsButton: NSButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        updateStatus()
    }

    override var representedObject: Any? {
        didSet {
            updateStatus()
        }
    }

    private func updateStatus() {
        guard let state = representedObject as? SFSafariExtensionState else {
            statusLabel?.stringValue = "Checking extension status..."
            return
        }
        if state.isEnabled {
            statusLabel?.stringValue = "Open Claude extension is enabled in Safari."
        } else {
            statusLabel?.stringValue = "Open Claude extension is disabled. Enable it in Safari > Settings > Extensions."
        }
    }

    @IBAction func openSafariExtensionPreferences(_ sender: Any) {
        SFSafariApplication.showPreferencesForExtension(
            withIdentifier: "com.maharajhaider.openclaude.extension"
        ) { error in
            if let error = error {
                DispatchQueue.main.async {
                    NSApp.presentError(error)
                }
            }
        }
    }
}

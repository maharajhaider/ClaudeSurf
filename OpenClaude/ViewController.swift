import Cocoa
import SafariServices

class ViewController: NSViewController {

    private let statusLabel = NSTextField(wrappingLabelWithString: "Checking extension status...")
    private let prefsButton = NSButton(title: "Open Safari Extensions", target: nil, action: nil)

    override func loadView() {
        view = NSView(frame: NSRect(x: 0, y: 0, width: 480, height: 200))
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        statusLabel.alignment = .center
        statusLabel.font = .systemFont(ofSize: 14)
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(statusLabel)

        prefsButton.bezelStyle = .rounded
        prefsButton.target = self
        prefsButton.action = #selector(openSafariPrefs)
        prefsButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(prefsButton)

        NSLayoutConstraint.activate([
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: 50),
            statusLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            statusLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            prefsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            prefsButton.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 24),
        ])
    }

    func updateStatus(enabled: Bool) {
        statusLabel.stringValue = enabled
            ? "Open Claude extension is enabled in Safari."
            : "Extension is disabled. Enable it in Safari > Settings > Extensions."
    }

    @objc private func openSafariPrefs() {
        SFSafariApplication.showPreferencesForExtension(
            withIdentifier: "com.maharajhaider.openclaude.extension"
        ) { error in
            if let error = error {
                DispatchQueue.main.async { NSApp.presentError(error) }
            }
        }
    }
}

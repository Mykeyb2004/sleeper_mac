import SwiftUI

@main
struct SleeperApp: App {
    init() {
        // Set App Icon
        if let imagePath = Bundle.module.path(forResource: "AppIcon", ofType: "png"),
           let image = NSImage(contentsOfFile: imagePath) {
            NSApplication.shared.applicationIconImage = image
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                // Removing the window background allows the Material in ContentView to show through beautifully
                // if supported by the OS window composition.
                .background(EffectView())
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.contentSize)
    }
}

// Helper to remove default background so Material works better
struct EffectView: NSViewRepresentable {
    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.state = .active
        view.material = .underWindowBackground // or .sidebar, .hudWindow
        view.blendingMode = .behindWindow
        return view
    }

    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {
    }
}

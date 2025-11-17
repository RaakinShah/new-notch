import SwiftUI
import Cocoa

class NotchWindow: NSPanel {
    var appState: AppState
    private var trackingArea: NSTrackingArea?

    init(appState: AppState) {
        self.appState = appState

        // Get screen dimensions
        let screen = NSScreen.main!
        let screenFrame = screen.frame

        // Position at top center (where notch would be)
        let windowWidth: CGFloat = 200
        let windowHeight: CGFloat = 40
        let xPosition = (screenFrame.width - windowWidth) / 2
        let yPosition = screenFrame.height - windowHeight

        let contentRect = NSRect(x: xPosition, y: yPosition, width: windowWidth, height: windowHeight)

        super.init(
            contentRect: contentRect,
            styleMask: [.borderless, .nonactivatingPanel, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )

        // Window configuration
        self.level = .statusBar
        self.backgroundColor = .clear
        self.isOpaque = false
        self.hasShadow = true
        self.collectionBehavior = [.canJoinAllSpaces, .stationary, .ignoresCycle]
        self.isMovableByWindowBackground = false

        // Set up SwiftUI content
        let contentView = NotchContentView()
            .environmentObject(appState)
        self.contentView = NSHostingView(rootView: contentView)

        // Setup tracking area for hover
        setupTrackingArea()
    }

    func setupTrackingArea() {
        trackingArea = NSTrackingArea(
            rect: self.frame,
            options: [.mouseEnteredAndExited, .activeAlways, .inVisibleRect],
            owner: self,
            userInfo: nil
        )
        if let trackingArea = trackingArea {
            self.contentView?.addTrackingArea(trackingArea)
        }
    }

    override func mouseEntered(with event: NSEvent) {
        if appState.activationMode == .hover || appState.activationMode == .clickAndHover {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                appState.isExpanded = true
            }
        }
    }

    override func mouseExited(with event: NSEvent) {
        if appState.activationMode == .hover || appState.activationMode == .clickAndHover {
            // Delay collapse slightly
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
                guard let self = self else { return }
                if !self.frame.contains(NSEvent.mouseLocation) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        self.appState.isExpanded = false
                    }
                }
            }
        }
    }
}

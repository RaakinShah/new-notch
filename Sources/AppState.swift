import SwiftUI
import Combine

class AppState: ObservableObject {
    @Published var isExpanded: Bool = false
    @Published var selectedTab: Tab = .widgets
    @Published var activationMode: ActivationMode = .click
    @Published var transparency: Double = 0.95
    @Published var padding: Double = 8.0
    @Published var trayItems: [TrayItem] = []

    enum Tab {
        case widgets
        case tray
    }

    enum ActivationMode: String, CaseIterable {
        case click = "Click"
        case hover = "Hover"
        case clickAndHover = "Click & Hover"
    }
}

struct TrayItem: Identifiable, Codable {
    let id: UUID
    var name: String
    var url: URL
    var type: ItemType

    enum ItemType: String, Codable {
        case file
        case folder
        case app
    }

    init(name: String, url: URL, type: ItemType) {
        self.id = UUID()
        self.name = name
        self.url = url
        self.type = type
    }
}

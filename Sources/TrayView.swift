import SwiftUI
import UniformTypeIdentifiers

struct TrayView: View {
    @EnvironmentObject var appState: AppState
    @State private var isDraggingOver = false

    var body: some View {
        VStack(spacing: 0) {
            if appState.trayItems.isEmpty {
                emptyTrayView
            } else {
                filledTrayView
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onDrop(of: [.fileURL], isTargeted: $isDraggingOver) { providers in
            handleDrop(providers: providers)
            return true
        }
    }

    var emptyTrayView: some View {
        VStack(spacing: 16) {
            Image(systemName: "tray")
                .font(.system(size: 48))
                .foregroundColor(.white.opacity(0.3))

            Text("Drop files, folders, or apps here")
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.6))

            Text("Your items will be stored for quick access")
                .font(.system(size: 11))
                .foregroundColor(.white.opacity(0.4))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(
                    isDraggingOver ? Color.blue : Color.white.opacity(0.1),
                    style: StrokeStyle(lineWidth: 2, dash: [8])
                )
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(isDraggingOver ? Color.blue.opacity(0.1) : Color.clear)
                )
        )
        .padding(appState.padding)
    }

    var filledTrayView: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("Tray Items")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)

                Spacer()

                Text("\(appState.trayItems.count)")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(.white.opacity(0.1))
                    )
            }
            .padding(appState.padding)

            Divider()
                .background(.white.opacity(0.1))

            // Items list
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(appState.trayItems) { item in
                        TrayItemRow(item: item)
                            .environmentObject(appState)
                    }
                }
                .padding(appState.padding)
            }

            Divider()
                .background(.white.opacity(0.1))

            // Drop zone indicator
            HStack {
                Image(systemName: "plus.circle.fill")
                    .foregroundColor(.white.opacity(0.4))
                Text("Drop more items here")
                    .font(.system(size: 11))
                    .foregroundColor(.white.opacity(0.4))
            }
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isDraggingOver ? Color.blue.opacity(0.2) : Color.white.opacity(0.05))
            )
            .padding(appState.padding)
        }
    }

    func handleDrop(providers: [NSItemProvider]) {
        for provider in providers {
            _ = provider.loadObject(ofClass: URL.self) { url, error in
                guard let url = url else { return }

                DispatchQueue.main.async {
                    let name = url.lastPathComponent
                    let type: TrayItem.ItemType

                    if url.pathExtension == "app" {
                        type = .app
                    } else if url.hasDirectoryPath {
                        type = .folder
                    } else {
                        type = .file
                    }

                    let item = TrayItem(name: name, url: url, type: type)
                    appState.trayItems.append(item)
                }
            }
        }
    }
}

struct TrayItemRow: View {
    let item: TrayItem
    @EnvironmentObject var appState: AppState
    @State private var isHovering = false

    var body: some View {
        HStack(spacing: 12) {
            // Icon
            Image(systemName: iconForType(item.type))
                .font(.system(size: 20))
                .foregroundColor(colorForType(item.type))
                .frame(width: 40, height: 40)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.white.opacity(0.1))
                )

            // Info
            VStack(alignment: .leading, spacing: 2) {
                Text(item.name)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white)
                    .lineLimit(1)

                Text(item.type.rawValue.capitalized)
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.5))
            }

            Spacer()

            // Actions
            if isHovering {
                HStack(spacing: 8) {
                    Button(action: { openItem() }) {
                        Image(systemName: "arrow.up.right.square")
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                    }
                    .buttonStyle(.plain)

                    Button(action: { deleteItem() }) {
                        Image(systemName: "trash")
                            .font(.system(size: 14))
                            .foregroundColor(.red)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isHovering ? Color.white.opacity(0.1) : Color.white.opacity(0.05))
        )
        .onHover { hovering in
            withAnimation(.easeInOut(duration: 0.2)) {
                isHovering = hovering
            }
        }
        .onTapGesture(count: 2) {
            openItem()
        }
    }

    func iconForType(_ type: TrayItem.ItemType) -> String {
        switch type {
        case .file:
            return "doc.fill"
        case .folder:
            return "folder.fill"
        case .app:
            return "app.fill"
        }
    }

    func colorForType(_ type: TrayItem.ItemType) -> Color {
        switch type {
        case .file:
            return .blue
        case .folder:
            return .yellow
        case .app:
            return .purple
        }
    }

    func openItem() {
        NSWorkspace.shared.open(item.url)
    }

    func deleteItem() {
        withAnimation {
            appState.trayItems.removeAll { $0.id == item.id }
        }
    }
}

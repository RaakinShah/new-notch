import SwiftUI

struct NotchContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentTime = Date()
    @State private var isHovering = false

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            if appState.isExpanded {
                expandedView
            } else {
                collapsedView
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onReceive(timer) { _ in
            currentTime = Date()
        }
    }

    var collapsedView: some View {
        HStack(spacing: 12) {
            Image(systemName: "circle.fill")
                .font(.system(size: 8))
                .foregroundColor(.green)

            Text(currentTime, style: .time)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white)

            Image(systemName: "chevron.down")
                .font(.system(size: 10, weight: .semibold))
                .foregroundColor(.white.opacity(0.6))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.black.opacity(appState.transparency))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(.white.opacity(0.1), lineWidth: 1)
                )
        )
        .onTapGesture {
            if appState.activationMode == .click || appState.activationMode == .clickAndHover {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    appState.isExpanded.toggle()
                }
            }
        }
        .transition(.scale.combined(with: .opacity))
    }

    var expandedView: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text("NotchNook")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)

                Spacer()

                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        appState.isExpanded = false
                    }
                }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(.white.opacity(0.6))
                        .frame(width: 20, height: 20)
                        .background(Circle().fill(.white.opacity(0.1)))
                }
                .buttonStyle(.plain)
            }
            .padding(appState.padding)

            // Tab selector
            HStack(spacing: 4) {
                TabButton(title: "Widgets", isSelected: appState.selectedTab == .widgets) {
                    appState.selectedTab = .widgets
                }
                TabButton(title: "Tray", isSelected: appState.selectedTab == .tray) {
                    appState.selectedTab = .tray
                }
            }
            .padding(.horizontal, appState.padding)
            .padding(.bottom, appState.padding)

            // Content
            if appState.selectedTab == .widgets {
                WidgetsView()
                    .environmentObject(appState)
            } else {
                TrayView()
                    .environmentObject(appState)
            }
        }
        .frame(width: 400, height: 500)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.black.opacity(appState.transparency))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(.white.opacity(0.1), lineWidth: 1)
                )
        )
        .shadow(color: .black.opacity(0.3), radius: 20, x: 0, y: 10)
        .transition(.scale(scale: 0.8).combined(with: .opacity))
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(isSelected ? .white : .white.opacity(0.5))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isSelected ? .white.opacity(0.15) : .clear)
                )
        }
        .buttonStyle(.plain)
    }
}

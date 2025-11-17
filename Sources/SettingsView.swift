import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        TabView {
            GeneralSettingsView()
                .environmentObject(appState)
                .tabItem {
                    Label("General", systemImage: "gearshape")
                }

            AppearanceSettingsView()
                .environmentObject(appState)
                .tabItem {
                    Label("Appearance", systemImage: "paintbrush")
                }

            AboutSettingsView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
        .frame(width: 500, height: 400)
    }
}

struct GeneralSettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Form {
            Section {
                Picker("Activation Mode:", selection: $appState.activationMode) {
                    ForEach(AppState.ActivationMode.allCases, id: \.self) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }

                Toggle("Launch at Login", isOn: .constant(false))
                    .help("Start NotchNook automatically when you log in")
            } header: {
                Text("Behavior")
            }

            Section {
                HStack {
                    Text("Clear Tray")
                    Spacer()
                    Button("Clear All Items") {
                        appState.trayItems.removeAll()
                    }
                    .foregroundColor(.red)
                }
            } header: {
                Text("Tray")
            }
        }
        .formStyle(.grouped)
        .padding(20)
    }
}

struct AppearanceSettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Form {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Transparency:")
                        Spacer()
                        Text("\(Int(appState.transparency * 100))%")
                            .foregroundColor(.secondary)
                    }

                    Slider(value: $appState.transparency, in: 0.5...1.0, step: 0.05)
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Padding:")
                        Spacer()
                        Text("\(Int(appState.padding))pt")
                            .foregroundColor(.secondary)
                    }

                    Slider(value: $appState.padding, in: 4...16, step: 2)
                }
            } header: {
                Text("Visual")
            }

            Section {
                HStack {
                    Text("Preview")
                    Spacer()
                    PreviewBox()
                        .environmentObject(appState)
                }
            } header: {
                Text("Preview")
            }
        }
        .formStyle(.grouped)
        .padding(20)
    }
}

struct PreviewBox: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(.black.opacity(appState.transparency))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.white.opacity(0.1), lineWidth: 1)
            )
            .frame(width: 100, height: 60)
            .overlay(
                Text("NotchNook")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(appState.padding / 2)
            )
    }
}

struct AboutSettingsView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "macwindow")
                .font(.system(size: 60))
                .foregroundColor(.accentColor)

            Text("NotchNook")
                .font(.system(size: 24, weight: .bold))

            Text("Version 1.0.0")
                .font(.system(size: 14))
                .foregroundColor(.secondary)

            Text("A Dynamic Island for your Mac")
                .font(.system(size: 12))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Spacer()

            VStack(spacing: 8) {
                Link("GitHub Repository", destination: URL(string: "https://github.com")!)
                Text("Made with ❤️ for macOS")
                    .font(.system(size: 11))
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(40)
    }
}

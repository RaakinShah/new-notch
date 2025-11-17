import SwiftUI
import MediaPlayer

struct WidgetsView: View {
    @EnvironmentObject var appState: AppState
    @State private var currentTime = Date()
    @State private var batteryLevel: Float = 0.0
    @State private var isCharging: Bool = false

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ScrollView {
            VStack(spacing: appState.padding * 2) {
                // Clock Widget
                ClockWidget(currentTime: currentTime)

                // Music Player Widget
                MusicPlayerWidget()

                // Calendar Widget
                CalendarWidget(currentTime: currentTime)

                // System Info Widget
                SystemInfoWidget(batteryLevel: batteryLevel, isCharging: isCharging)

                // Quick Actions
                QuickActionsWidget()
            }
            .padding(appState.padding)
        }
        .onReceive(timer) { _ in
            currentTime = Date()
            updateBatteryInfo()
        }
        .onAppear {
            updateBatteryInfo()
        }
    }

    func updateBatteryInfo() {
        // Note: Battery info requires entitlements in a real app
        // This is a placeholder implementation
        batteryLevel = 0.85
        isCharging = false
    }
}

struct ClockWidget: View {
    let currentTime: Date

    var body: some View {
        VStack(spacing: 8) {
            Text(currentTime, style: .time)
                .font(.system(size: 48, weight: .thin))
                .foregroundColor(.white)

            Text(currentTime, style: .date)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.05))
        )
    }
}

struct MusicPlayerWidget: View {
    @State private var isPlaying = false
    @State private var currentTrack = "No Music Playing"
    @State private var currentArtist = "Unknown Artist"

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "music.note")
                    .font(.system(size: 20))
                    .foregroundColor(.white.opacity(0.7))
                    .frame(width: 50, height: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.white.opacity(0.1))
                    )

                VStack(alignment: .leading, spacing: 4) {
                    Text(currentTrack)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.white)
                        .lineLimit(1)

                    Text(currentArtist)
                        .font(.system(size: 11))
                        .foregroundColor(.white.opacity(0.6))
                        .lineLimit(1)
                }

                Spacer()
            }

            HStack(spacing: 20) {
                Button(action: { previousTrack() }) {
                    Image(systemName: "backward.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.plain)

                Button(action: { togglePlayPause() }) {
                    Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(.white)
                }
                .buttonStyle(.plain)

                Button(action: { nextTrack() }) {
                    Image(systemName: "forward.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.white)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.05))
        )
    }

    func togglePlayPause() {
        isPlaying.toggle()
        // In a real app, integrate with MediaPlayer or AppleScript
    }

    func nextTrack() {
        // Implement next track functionality
    }

    func previousTrack() {
        // Implement previous track functionality
    }
}

struct CalendarWidget: View {
    let currentTime: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "calendar")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.7))

                Text("Today")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)

                Spacer()
            }

            VStack(spacing: 8) {
                CalendarEventRow(time: "10:00 AM", title: "Team Meeting", color: .blue)
                CalendarEventRow(time: "2:00 PM", title: "Design Review", color: .purple)
                CalendarEventRow(time: "4:30 PM", title: "Coffee Break", color: .orange)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.05))
        )
    }
}

struct CalendarEventRow: View {
    let time: String
    let title: String
    let color: Color

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)

            Text(time)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
                .frame(width: 70, alignment: .leading)

            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.white)

            Spacer()
        }
    }
}

struct SystemInfoWidget: View {
    let batteryLevel: Float
    let isCharging: Bool

    var body: some View {
        HStack(spacing: 16) {
            // Battery
            VStack(spacing: 4) {
                HStack(spacing: 4) {
                    Image(systemName: isCharging ? "bolt.fill" : "battery.100")
                        .font(.system(size: 12))
                        .foregroundColor(.green)

                    Text("\(Int(batteryLevel * 100))%")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white)
                }

                Text("Battery")
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.6))
            }
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white.opacity(0.05))
            )

            // CPU (placeholder)
            VStack(spacing: 4) {
                HStack(spacing: 4) {
                    Image(systemName: "cpu")
                        .font(.system(size: 12))
                        .foregroundColor(.blue)

                    Text("24%")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white)
                }

                Text("CPU")
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.6))
            }
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white.opacity(0.05))
            )

            // Memory (placeholder)
            VStack(spacing: 4) {
                HStack(spacing: 4) {
                    Image(systemName: "memorychip")
                        .font(.system(size: 12))
                        .foregroundColor(.purple)

                    Text("8.2GB")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white)
                }

                Text("Memory")
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.6))
            }
            .frame(maxWidth: .infinity)
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white.opacity(0.05))
            )
        }
    }
}

struct QuickActionsWidget: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Actions")
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.white)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                QuickActionButton(icon: "camera.fill", title: "Camera", color: .blue) {
                    openCamera()
                }
                QuickActionButton(icon: "mic.fill", title: "Voice", color: .red) {
                    openVoice()
                }
                QuickActionButton(icon: "doc.fill", title: "Notes", color: .yellow) {
                    openNotes()
                }
                QuickActionButton(icon: "calendar", title: "Calendar", color: .orange) {
                    openCalendar()
                }
                QuickActionButton(icon: "gearshape.fill", title: "Settings", color: .gray) {
                    openSettings()
                }
                QuickActionButton(icon: "moon.fill", title: "DND", color: .purple) {
                    toggleDND()
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.05))
        )
    }

    func openCamera() {
        // Open camera app or photo booth
        NSWorkspace.shared.open(URL(string: "facetime://")!)
    }

    func openVoice() {
        // Open voice memos or recording
    }

    func openNotes() {
        NSWorkspace.shared.launchApplication("Notes")
    }

    func openCalendar() {
        NSWorkspace.shared.launchApplication("Calendar")
    }

    func openSettings() {
        // Open system settings
    }

    func toggleDND() {
        // Toggle Do Not Disturb
    }
}

struct QuickActionButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(Circle().fill(color.opacity(0.3)))

                Text(title)
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(0.8))
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

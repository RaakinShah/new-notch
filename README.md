# NotchNook

A Dynamic Island-style app for macOS that transforms your MacBook's notch into a functional utility hub.

![macOS](https://img.shields.io/badge/macOS-14.6+-blue)
![Swift](https://img.shields.io/badge/Swift-5.9+-orange)
![License](https://img.shields.io/badge/license-MIT-green)

## Features

### 🎛️ Dynamic Island Interface
- **Collapsed State**: Minimalist notch indicator showing time and status
- **Expanded State**: Full-featured panel with widgets and file tray
- **Smooth Animations**: Spring-based transitions for a polished feel

### 📱 Widgets (Nook)
- **Clock Widget**: Large time display with date
- **Music Player**: Media controls with now playing info
- **Calendar**: Today's events at a glance
- **System Info**: Battery, CPU, and memory monitoring
- **Quick Actions**: Launch apps and toggle system settings

### 📂 File Tray
- **Drag & Drop**: Add files, folders, and apps for quick access
- **Quick Open**: Double-click to open items
- **Easy Management**: Hover to reveal delete and open buttons
- **Type Indicators**: Visual icons for files, folders, and apps

### ⚙️ Customization
- **Activation Modes**: Click, hover, or both
- **Transparency Control**: Adjust window opacity (50-100%)
- **Padding Options**: Fine-tune spacing (4-16pt)
- **Menu Bar Integration**: Quick access from status bar

## Requirements

- macOS 14.6 (Sonoma) or later
- Xcode 15.0+ (for building from source)
- Swift 5.9+

## Installation

### Building from Source

1. Clone the repository:
```bash
git clone https://github.com/yourusername/new-notch.git
cd new-notch
```

2. Build the project:
```bash
swift build -c release
```

3. Run the app:
```bash
swift run
```

### Creating an App Bundle

To create a standalone macOS application:

1. Build for release:
```bash
swift build -c release
```

2. The executable will be in `.build/release/NotchNook`

3. Optionally create an app bundle:
```bash
mkdir -p NotchNook.app/Contents/MacOS
cp .build/release/NotchNook NotchNook.app/Contents/MacOS/
```

## Usage

### First Launch
1. Run the app - you'll see a menu bar icon (window symbol)
2. Click the icon or press the notch area to expand the panel
3. Choose between Widgets and Tray tabs

### Activation Methods
- **Click Mode**: Click the collapsed notch to expand
- **Hover Mode**: Move mouse over the notch area to expand
- **Click & Hover**: Both methods work

### Adding Items to Tray
1. Switch to the "Tray" tab
2. Drag files, folders, or applications into the tray area
3. Double-click items to open them
4. Hover over items to reveal delete/open buttons

### Customizing Appearance
1. Click menu bar icon → Settings
2. Adjust transparency and padding sliders
3. Changes apply immediately

## Keyboard Shortcuts

- `Cmd + N`: Toggle NotchNook panel
- `Cmd + ,`: Open Settings
- `Cmd + Q`: Quit application

## Features Comparison

| Feature | NotchNook (This App) | Original NotchNook |
|---------|---------------------|-------------------|
| Dynamic Island UI | ✅ | ✅ |
| Widgets | ✅ | ✅ |
| File Tray | ✅ | ✅ |
| Music Controls | ✅ | ✅ |
| System Monitoring | ✅ | ✅ |
| Customization | ✅ | ✅ |
| Multi-monitor | 🔄 Planned | ✅ |
| Live Activities | 🔄 Planned | ✅ |

## Development

### Project Structure
```
new-notch/
├── Package.swift           # Swift Package Manager config
├── Sources/
│   ├── main.swift         # App entry point
│   ├── AppDelegate.swift  # Menu bar & window setup
│   ├── AppState.swift     # Shared state management
│   ├── NotchWindow.swift  # Custom NSPanel window
│   ├── NotchContentView.swift  # Main UI container
│   ├── WidgetsView.swift  # Widgets tab content
│   ├── TrayView.swift     # File tray tab content
│   └── SettingsView.swift # Settings window
└── README.md
```

### Adding New Widgets

Create a new widget view in `WidgetsView.swift`:

```swift
struct MyCustomWidget: View {
    var body: some View {
        VStack {
            // Your widget content
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.05))
        )
    }
}
```

Then add it to the `WidgetsView` VStack.

### Modifying Activation Behavior

Edit the `NotchWindow.swift` file to customize hover/click detection:

```swift
override func mouseEntered(with event: NSEvent) {
    // Custom hover behavior
}
```

## Troubleshooting

### App doesn't appear at launch
- Check if the menu bar icon is visible (window symbol)
- Try clicking the icon manually
- Check System Settings → Privacy & Security for permissions

### Widgets not updating
- Some widgets require system permissions (Calendar, Media)
- Grant permissions in System Settings → Privacy & Security

### Hover mode not working
- Ensure activation mode is set to "Hover" or "Click & Hover" in Settings
- Check that the window can receive mouse events

## Roadmap

- [ ] Media player integration with Apple Music/Spotify
- [ ] Calendar event integration with System Calendar
- [ ] Real-time CPU/Memory monitoring
- [ ] Custom widget API
- [ ] Multi-monitor support
- [ ] Gestures (swipe down to expand)
- [ ] Widget marketplace
- [ ] Themes and color schemes
- [ ] Launch at login functionality
- [ ] Keyboard shortcut customization

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Inspired by [NotchNook](https://lo.cafe/notchnook) by lo-cafe
- Apple's Dynamic Island concept
- macOS SwiftUI framework

## Disclaimer

This is an independent project inspired by NotchNook. It is not affiliated with or endorsed by the original NotchNook developers.

## Support

If you encounter any issues or have questions:
- Open an issue on GitHub
- Check existing issues for solutions
- Review the troubleshooting section above

---

Made with ❤️ for macOS

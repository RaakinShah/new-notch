# Contributing to NotchNook

Thank you for your interest in contributing to NotchNook! This document provides guidelines and instructions for contributing.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone https://github.com/yourusername/new-notch.git`
3. Create a feature branch: `git checkout -b feature/your-feature-name`
4. Make your changes
5. Test your changes thoroughly
6. Commit with clear messages: `git commit -m "Add feature: description"`
7. Push to your fork: `git push origin feature/your-feature-name`
8. Open a Pull Request

## Development Setup

### Prerequisites
- macOS 14.6 or later
- Xcode 15.0+ with Swift 5.9+
- Basic knowledge of SwiftUI

### Building the Project
```bash
swift build
```

### Running the Project
```bash
swift run
```

### Creating an App Bundle
```bash
chmod +x build.sh
./build.sh
```

## Code Style

### Swift Style Guidelines
- Use 4 spaces for indentation
- Follow Apple's Swift API Design Guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions focused and concise

### SwiftUI Best Practices
- Use `@State` for local state
- Use `@EnvironmentObject` for shared state
- Prefer composition over inheritance
- Extract reusable views into separate components

### Example
```swift
// Good
struct MyWidget: View {
    @State private var isExpanded = false

    var body: some View {
        VStack {
            // Widget content
        }
    }
}

// Not recommended
struct MyWidget: View {
    var body: some View {
        VStack {
            // 200 lines of nested code
        }
    }
}
```

## Adding New Features

### Widget Development
1. Create a new widget view in `Sources/WidgetsView.swift`
2. Follow the existing widget structure
3. Use consistent styling (opacity, corner radius, padding)
4. Add to the widgets VStack in `WidgetsView`

Example:
```swift
struct NewWidget: View {
    var body: some View {
        VStack {
            Text("My Widget")
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white.opacity(0.05))
        )
    }
}
```

### Settings Options
1. Add state to `AppState.swift`
2. Create UI in `SettingsView.swift`
3. Apply settings in relevant views

## Testing

### Manual Testing Checklist
- [ ] App launches without crashes
- [ ] Menu bar icon appears
- [ ] Notch expands/collapses smoothly
- [ ] All widgets display correctly
- [ ] File tray accepts drops
- [ ] Settings changes apply immediately
- [ ] No memory leaks during extended use

### Testing on Different macOS Versions
- Test on minimum supported version (14.6)
- Test on latest macOS version
- Test on both Intel and Apple Silicon Macs

## Pull Request Guidelines

### Before Submitting
- [ ] Code builds without errors
- [ ] No compiler warnings
- [ ] Tested all changed functionality
- [ ] Updated documentation if needed
- [ ] Followed code style guidelines

### PR Description Template
```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
Describe how you tested your changes

## Screenshots (if applicable)
Add screenshots for UI changes

## Checklist
- [ ] Code builds successfully
- [ ] Tested on macOS 14.6+
- [ ] No new warnings
- [ ] Documentation updated
```

## Feature Requests

We welcome feature requests! Please:
1. Check if the feature is already requested
2. Open a new issue with the "enhancement" label
3. Clearly describe the feature and its benefits
4. Include mockups or examples if applicable

## Bug Reports

When reporting bugs, include:
- macOS version
- App version
- Steps to reproduce
- Expected behavior
- Actual behavior
- Screenshots or logs if applicable

## Code Review Process

1. All PRs require review before merging
2. Address review comments promptly
3. Keep PRs focused and reasonably sized
4. Rebase on main if conflicts arise

## Areas for Contribution

### High Priority
- Media player integration (Apple Music, Spotify)
- Calendar event integration
- Real CPU/Memory monitoring
- Multi-monitor support

### Medium Priority
- Custom widget API
- Theming system
- Additional quick actions
- Keyboard shortcut customization

### Good First Issues
- UI refinements
- Additional widgets
- Documentation improvements
- Bug fixes

## Questions?

- Open a discussion on GitHub
- Check existing issues and PRs
- Read the README thoroughly

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

Thank you for contributing to NotchNook! 🎉

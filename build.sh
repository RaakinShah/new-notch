#!/bin/bash

# Build script for NotchNook

set -e

echo "🔨 Building NotchNook..."

# Clean previous builds
echo "🧹 Cleaning previous builds..."
rm -rf .build
rm -rf NotchNook.app

# Build the project
echo "📦 Building release binary..."
swift build -c release

# Create app bundle
echo "📱 Creating app bundle..."
mkdir -p NotchNook.app/Contents/MacOS
mkdir -p NotchNook.app/Contents/Resources

# Copy executable
cp .build/release/NotchNook NotchNook.app/Contents/MacOS/

# Copy Info.plist
cp Info.plist NotchNook.app/Contents/

echo "✅ Build complete!"
echo ""
echo "📂 App bundle created at: NotchNook.app"
echo ""
echo "To run the app:"
echo "  ./NotchNook.app/Contents/MacOS/NotchNook"
echo ""
echo "Or double-click NotchNook.app in Finder"

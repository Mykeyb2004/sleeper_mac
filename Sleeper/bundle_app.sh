#!/bin/bash

# Configuration
APP_NAME="Sleeper"
BUILD_DIR=".build/release"
OUTPUT_DIR="."
BUNDLE_NAME="${APP_NAME}.app"

# 1. Build release version
echo "Building Release Configuration..."
swift build -c release

# 2. Create Directory Structure
echo "Creating App Bundle Structure..."
mkdir -p "${OUTPUT_DIR}/${BUNDLE_NAME}/Contents/MacOS"
mkdir -p "${OUTPUT_DIR}/${BUNDLE_NAME}/Contents/Resources"

# 3. Copy Executable
echo "Copying Executable..."
cp "${BUILD_DIR}/${APP_NAME}" "${OUTPUT_DIR}/${BUNDLE_NAME}/Contents/MacOS/"

# 4. Copy Info.plist
echo "Copying Info.plist..."
cp "Info.plist" "${OUTPUT_DIR}/${BUNDLE_NAME}/Contents/"

# 5. Generate and Copy Icons
echo "Generating AppIcon.icns..."
ICON_SOURCE="logo.png"

# Create a temporary iconset directory
mkdir -p Sleeper.iconset

# Helper function to resize
create_icon() {
    sips -z $1 $1 "$ICON_SOURCE" --out "Sleeper.iconset/icon_${1}x${1}.png" > /dev/null
    sips -z $1 $1 "$ICON_SOURCE" --out "Sleeper.iconset/icon_$(($1 / 2))x$(($1 / 2))@2x.png" > /dev/null
}

# Generate standard sizes for macOS
create_icon 512
create_icon 256
create_icon 128
create_icon 32
create_icon 16

# Convert iconset to icns
iconutil -c icns Sleeper.iconset -o "${OUTPUT_DIR}/${BUNDLE_NAME}/Contents/Resources/AppIcon.icns"

# Cleanup
rm -rf Sleeper.iconset

# 6. Remove metadata to fix "damaged" warning on local build due to signature issues
xattr -cr "${OUTPUT_DIR}/${BUNDLE_NAME}"

echo "Done! ${BUNDLE_NAME} created."

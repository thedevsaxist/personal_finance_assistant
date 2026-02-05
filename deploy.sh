#!/bin/bash

# --- CONFIGURATION ---
PUBSPEC="pubspec.yaml"
ENTRY_POINT="lib/main_prod.dart" # Your production file

# 1. Read the current version from pubspec.yaml
# Finds line starting with "version: "
CURRENT_VERSION_LINE=$(grep "version: " $PUBSPEC)
# Extracts the part after "version: " (e.g., 1.0.0+10)
FULL_VERSION=${CURRENT_VERSION_LINE#version: }

# Split into Version (1.0.0) and Build Number (10)
VERSION_NAME=$(echo $FULL_VERSION | cut -d'+' -f1)
BUILD_NUMBER=$(echo $FULL_VERSION | cut -d'+' -f2)

# 2. Increment Build Number
NEW_BUILD_NUMBER=$((BUILD_NUMBER + 1))
NEW_VERSION_NAME=$VERSION_NAME

# --- AUTOMATIC 2.0 LOGIC ---
# Example Condition: If build number reaches 100, reset it to 1 and bump to 2.0.0
if [ "$NEW_BUILD_NUMBER" -ge 100 ]; then
    echo "🎉 Milestone reached! upgrading to 2.0.0"
    NEW_VERSION_NAME="2.0.0"
    NEW_BUILD_NUMBER=1
fi

# Construct new version string
NEW_FULL_VERSION="$NEW_VERSION_NAME+$NEW_BUILD_NUMBER"

# 3. Update pubspec.yaml
# This command replaces the old version line with the new one
sed -i '' "s/version: $FULL_VERSION/version: $NEW_FULL_VERSION/" $PUBSPEC

echo "✅ Updated Version: $FULL_VERSION -> $NEW_FULL_VERSION"

# 4. Run the Build
echo "🚀 Starting Build..."
flutter build ipa --release -t $ENTRY_POINT

echo "✅ Build Complete! Don't forget to push the version change to git."

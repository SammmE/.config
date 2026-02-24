#!/usr/bin/env fish

# ---------------------------------------------------------
# 1. System Update (Void Linux)
# ---------------------------------------------------------
echo -e "\n\033[1;34m:: Updating Void Linux System...\033[0m"
sudo xbps-install -Syu

# ---------------------------------------------------------
# 2. Helium Browser Auto-Update
# ---------------------------------------------------------
echo -e "\n\033[1;34m:: Checking for Helium updates...\033[0m"

# Configuration
set HELIUM_DIR "$HOME/.local/share/helium"
set VERSION_FILE "$HELIUM_DIR/version.txt"
set REPO "imputnet/helium-linux"

# Ensure directory exists
if not test -d $HELIUM_DIR
    mkdir -p $HELIUM_DIR
end

# Get the latest release tag from GitHub API
# We use simple grep/cut to avoid needing 'jq' installed
set LATEST_TAG (curl -s "https://api.github.com/repos/$REPO/releases/latest" | grep '"tag_name":' | cut -d '"' -f 4)

# check if curl succeeded
if test -z "$LATEST_TAG"
    echo "Error: Could not fetch latest version from GitHub."
    exit 1
end

# Get current local version
set CURRENT_VERSION "none"
if test -f $VERSION_FILE
    set CURRENT_VERSION (cat $VERSION_FILE)
end

echo "   Local version:  $CURRENT_VERSION"
echo "   Latest version: $LATEST_TAG"

# Compare versions
if test "$LATEST_TAG" = "$CURRENT_VERSION"
    echo -e "\033[1;32m:: Helium is already up to date.\033[0m"
else
    echo -e "\033[1;33m:: Update found! Downloading Helium $LATEST_TAG...\033[0m"

    # Find the download URL for the x86_64 AppImage
    set DOWNLOAD_URL (curl -s "https://api.github.com/repos/$REPO/releases/latest" | grep "browser_download_url" | grep "x86_64.AppImage" | head -n 1 | cut -d '"' -f 4)

    if test -z "$DOWNLOAD_URL"
        echo "Error: Could not find download URL."
        exit 1
    end

    # Create a temporary directory
    set TMP_DIR (mktemp -d)
    set APPIMAGE_PATH "$TMP_DIR/helium.AppImage"

    # Download
    curl -L -o $APPIMAGE_PATH $DOWNLOAD_URL --progress-bar

    # Extract
    echo ":: Extracting AppImage..."
    chmod +x $APPIMAGE_PATH
    pushd $TMP_DIR
    $APPIMAGE_PATH --appimage-extract > /dev/null
    popd

    # Install (Swap folders)
    # We remove the contents of the old folder and move new ones in
    echo ":: Installing..."
    
    # Safety check: ensure extraction actually happened
    if test -d "$TMP_DIR/squashfs-root"
        rm -rf $HELIUM_DIR/*
        mv $TMP_DIR/squashfs-root/* $HELIUM_DIR/
        
        # Update version file
        echo $LATEST_TAG > $VERSION_FILE
        
        # Cleanup
        rm -rf $TMP_DIR
        
        echo -e "\033[1;32m:: Helium updated to $LATEST_TAG successfully!\033[0m"
    else
        echo "Error: Extraction failed."
        rm -rf $TMP_DIR
        exit 1
    end
end

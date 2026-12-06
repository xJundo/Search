#!/bin/sh
# Installs Search for Linux for the current user. Arch / Omarchy.
set -e
cd "$(dirname "$0")"
pacman -Q webkitgtk-6.0 libadwaita python-gobject >/dev/null 2>&1 || sudo pacman -S --needed webkitgtk-6.0 libadwaita python-gobject
install -Dm755 search-browser ~/.local/bin/search-browser
install -Dm644 search-browser.desktop ~/.local/share/applications/search-browser.desktop
update-desktop-database ~/.local/share/applications 2>/dev/null || true
echo "Installed. Make it the default browser: xdg-settings set default-web-browser search-browser.desktop"

#!/bin/bash

# GNOME Panel Blur Theme Installer
# Author: Michiel Van Haegenborgh
# GitHub: https://github.com/michielvha/gnome-panel-blur-theme

set -e

echo "🎨 Installing GNOME Panel Blur Theme..."
echo ""

# Check if running GNOME
if [ "$XDG_CURRENT_DESKTOP" != "GNOME" ] && [ "$XDG_CURRENT_DESKTOP" != "ubuntu:GNOME" ]; then
    echo "⚠️  Warning: This theme is designed for GNOME Shell"
    echo "   Your current desktop: $XDG_CURRENT_DESKTOP"
    echo ""
fi

# Create themes directory
mkdir -p ~/.themes
echo "✓ Created ~/.themes directory"

# Copy theme
cp -r BlurredPanels ~/.themes/
echo "✓ Copied theme to ~/.themes/BlurredPanels"

# Enable User Themes extension
if command -v gnome-extensions &> /dev/null; then
    gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com 2>/dev/null || true
    echo "✓ Enabled User Themes extension"
else
    echo "⚠️  Could not find gnome-extensions command"
    echo "   Please manually enable the User Themes extension"
fi

# Set the theme
gsettings set org.gnome.shell.extensions.user-theme name 'BlurredPanels'
echo "✓ Applied BlurredPanels theme"

echo ""
echo "✨ Installation complete!"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📝 RELOAD GNOME SHELL:"
echo "   • Wayland (default): Changes apply in a few seconds automatically"
echo "   • X11: Press Alt+F2, type 'r', press Enter"
echo "   • Or: Log out and back in (works for both)"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "💡 Optional:"
echo "   Install 'Blur my Shell' extension for additional blur effects:"
echo "   https://extensions.gnome.org/extension/3193/blur-my-shell/"
echo ""
echo "🎨 Customization:"
echo "   Edit ~/.themes/BlurredPanels/gnome-shell/gnome-shell.css"
echo "   to adjust blur intensity and opacity"
echo ""

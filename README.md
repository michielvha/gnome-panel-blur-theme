# GNOME Panel Blur Theme

A minimal GNOME Shell theme that adds macOS Sequoia-style frosted glass blur effects to panel dropdowns (calendar, notifications, quick settings) without requiring extensions to be modified.

![GNOME Panel Blur Theme](screenshots/preview.png)

## ✨ Features

- **macOS Sequoia frosted glass aesthetic** - Heavy blur with high saturation (saturate 180%, blur 40px)
- **Semi-transparent backgrounds** for legible text
- **Adaptive light/dark mode** support
- **Minimal & Performant** - Only targets essential classes (no performance hit)
- **Works alongside Blur my Shell** extension
- **No conflicts** with other themes

## 📦 What gets blurred

- Calendar dropdown
- Notifications panel  
- Quick Settings menu
- Clipboard history (if you have the extension)
- All popup menus

## 🖼️ Screenshots

### Calendar Dropdown
Clean, blurred calendar with transparent day buttons and a blue circle for today's date.

### Quick Settings
Frosted glass effect on the quick settings panel with semi-transparent toggle buttons.

### Clipboard History  
If you use a clipboard manager extension, it gets the same beautiful blur treatment.

## 📋 Requirements

- **GNOME Shell 46** (tested on Ubuntu 24.04 LTS)
- **User Themes extension** enabled
- **Recommended:** [Blur my Shell](https://extensions.gnome.org/extension/3193/blur-my-shell/) extension for additional blur effects
- **Best with:** Yaru-blue-dark theme (Ubuntu default)

## 🚀 Installation

### Method 1: Automatic Install (Recommended)

```bash
# Clone the repository
git clone https://github.com/michielvha/gnome-panel-blur-theme.git
cd gnome-panel-blur-theme

# Run the install script
./install.sh
```

### Method 2: Manual Install

```bash
# Create themes directory if it doesn't exist
mkdir -p ~/.themes

# Copy the theme
cp -r BlurredPanels ~/.themes/

# Enable User Themes extension
gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com

# Set the theme
gsettings set org.gnome.shell.extensions.user-theme name 'BlurredPanels'
```

**Then reload GNOME Shell:**
- **Wayland (default on Ubuntu 24.04):** Changes apply immediately or after a few seconds
- **X11:** Press `Alt+F2`, type `r`, and press Enter. Or log out and back in.

## 🗑️ Uninstallation

```bash
# Reset to default theme
gsettings set org.gnome.shell.extensions.user-theme name ''

# Remove the theme (optional)
rm -rf ~/.themes/BlurredPanels
```

## 🎨 Customization

### Adjust Blur Intensity

Edit `~/.themes/BlurredPanels/gnome-shell/gnome-shell.css` and modify these values:

```css
/* Increase blur (default is 40px) */
backdrop-filter: saturate(180%) blur(60px) !important;

/* Decrease blur */
backdrop-filter: saturate(180%) blur(20px) !important;
```

### Adjust Opacity

```css
/* More opaque (less transparent) - better for readability */
background-color: rgba(28, 28, 30, 0.95) !important;

/* More transparent - more see-through effect */
background-color: rgba(28, 28, 30, 0.70) !important;
```

After making changes, reload the theme:

```bash
# Reload the theme
gsettings set org.gnome.shell.extensions.user-theme name ''
gsettings set org.gnome.shell.extensions.user-theme name 'BlurredPanels'
```

**Wayland:** Changes apply immediately or after a few seconds  
**X11:** Press `Alt+F2`, type `r`, and press Enter

## 🧪 Compatibility

| OS | GNOME Version | Status |
|---|---|---|
| Ubuntu 24.04 LTS | 46 | ✅ Fully Tested |
| Ubuntu 24.10 | 47 | ⚠️ Should work |
| Fedora 40 | 46 | ⚠️ Should work |
| Other distros | 46+ | ⚠️ May need adjustments |

## 🐛 Troubleshooting

### Theme not applying?

```bash
# Make sure User Themes extension is enabled
gnome-extensions list --enabled | grep user-theme

# If not listed, enable it:
gnome-extensions enable user-theme@gnome-shell-extensions.gcampax.github.com

# Reload GNOME Shell
# Wayland: Wait a few seconds or restart your session
# X11: Press Alt+F2, type 'r', press Enter
```

### Performance issues?

Reduce the blur amount in the CSS file (try `blur(20px)` instead of `blur(40px)`).

### Conflicts with other themes?

This theme is designed to work alongside your GTK theme. It only modifies GNOME Shell panel dropdowns. If you experience conflicts, you can combine this with other GNOME Shell themes by merging the CSS files.

## 🤝 Contributing

Contributions are welcome! If you find issues or have improvements:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/improvement`)
3. Commit your changes (`git commit -am 'Add improvement'`)
4. Push to the branch (`git push origin feature/improvement`)
5. Open a Pull Request

## 💡 Background

This theme was created as a solution for [blur-my-shell issue #576](https://github.com/aunetx/blur-my-shell/issues/576) - adding blur to panel dropdowns that the extension doesn't currently support.

The goal was to create a minimal, performant CSS-only solution that provides the macOS Sequoia frosted glass aesthetic without modifying any extensions or core GNOME Shell code.

## 🙏 Credits

- **Author:** Michiel Van Haegenborgh ([@michielvha](https://github.com/michielvha))
- **Inspiration:** macOS Sequoia frosted glass material design
- **Related:** [Blur my Shell Extension](https://github.com/aunetx/blur-my-shell) by aunetx

## 📄 License

MIT License - feel free to use and modify!

See [LICENSE](LICENSE) for details.

---

**Enjoy your blurred panels!** ✨

If you find this useful, consider:
- ⭐ Starring the repo
- 🐛 Reporting issues
- 🔀 Contributing improvements
- 📢 Sharing with others


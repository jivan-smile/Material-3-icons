# Material-3-icons

Material-3-icons is a minimal, opinionated icon theme inspired by **Material 3**, designed primarily for **GTK4 Nautilus** and modern Linux desktops.

This project focuses on clarity, consistency, and usability rather than replacing every possible icon.

---

## What This Theme Does

- Provides Material 3 inspired folder icons
- Improves file-type icons where icons add value
- Unifies **all executable and script files** under a terminal-style icon
- Works cleanly with GTK4 Nautilus
- Uses SVG icons only for proper scaling

The theme **inherits from Adwaita**, so anything not explicitly overridden falls back safely to system defaults.

---

## Intentional Design Decisions

Some icons are **intentionally not overridden**.

### Video files
Video icons are often not forced because Nautilus can show the **first frame of the video as a thumbnail**.  
Thumbnails provide better context than static icons, so overriding them everywhere would reduce usability.

### Images and documents
Where previews provide more information than icons, default preview behavior is preserved.

These are deliberate usability choices, not missing features.

---

## Executable and Script Icons

All executable files are intentionally displayed using a **terminal-style icon**, including:

- ELF binaries
- Shell scripts (sh, bash, fish, etc.)
- AppImages
- Other executable formats
- And makes code file like json and etc

This makes executables easy to identify at a glance.

---


### User installation

```sh
git clone https://github.com/jivan-smile/Material-3-icons.git
cd Material-3-icons
sh install.sh

### User uninstallation

## User uninstallation

rm -rf ~/.local/share/icons/Material-3-icons

## System uninstallation

sudo rm -rf /usr/share/icons/Material-3-icons


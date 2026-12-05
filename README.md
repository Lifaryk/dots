# Void Linux + dwm + st Dotfiles

Minimalist, lightweight rice based on **Void Linux (`runit`)** and **suckless (`dwm` + `st`)** in a muted dusty-rose & parchment palette. Idle RAM usage is **~200–250 MB**.

![Desktop Preview](ss.png)

## Stack & Utilities
* **OS:** Void Linux (`glibc`, `runit`)
* **WM:** `dwm` (4 Roman tags `I II III IV`, thin accent borders, gaps)
* **Terminal:** `st` (`DejaVu Sans Mono`, custom palette)
* **Launcher & Hotkeys:** `dmenu`, `sxhkd`
* **Optimization:** `zramen`, `tlp`, `NetworkManager`

## Color Palette

| Role | HEX | Description |
| :--- | :--- | :--- |
| **Background** | `#161616` | Deep charcoal black |
| **Foreground** | `#cfc2af` | Warm parchment / cream |
| **Accent** | `#b06574` | Muted dusty rose |
| **Inactive** | `#665b50` | Dark grayish brown |

## Keybindings

| Shortcut | Action |
| :--- | :--- |
| `Alt + Shift + Enter` | Open `st` terminal |
| `Alt + p` | Launch `dmenu` |
| `Alt + b` | Show connected Bluetooth devices battery (`bt-panel`) |
| `Alt + Shift + Right / Left` | Switch wallpaper next / previous (`wall-switch`) |
| `Alt + 1..4` | Switch between tags `I II III IV` |
| `Alt + Shift + c` | Close active window |
| `Alt + Shift + q` | Quit `dwm` |

## Quick Install
```bash
git clone https://github.com ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

# Hyprift Shell Switcher

Persona-inspired Quickshell switcher and opaque transition loader for Hyprland.



<img width="1920" height="1080" alt="preview" src="https://github.com/user-attachments/assets/1eebb5d7-efd8-4111-a871-8b1bb29b4400" />

## Installation
```bash
git clone https://github.com/b1ond3d/Hyprift-Shell-Switcher.git
cd Hyprift-Shell-Switcher
./install.sh
```

### **Quick Install**

```
curl -fsSL https://raw.githubusercontent.com/b1ond3d/Hyprift-Shell-Switcher/main/install.sh | bash
```

### **Uninstall**

```
~/.config/quickshell/hyprift/uninstall.sh --uninstall
```

## Features
- Curved cascading Persona menu with animated turquoise brushstroke highlights and auto-scaling for large shell lists
- 100% opaque staged boot screen (`STOPPING`, `BINDING`, `LAUNCHING`, `ENGAGED`)
- Auto-discovers Quickshell configs (`~/.config/quickshell`, `/etc/xdg/quickshell`, `/usr/share/quickshell`) and system shells (`dms`, `noctalia-shell`, `caelestia`, `hyprpanel`, `ags`, `ignis`, `eww`, `ironbar`)
- Extensible CLI (`--add`, `--remove`, `--list`) for custom shells and launch commands
- Automatically binds `SUPER + H` in Hyprland (both `.lua` and `.conf` configs) during install

## Controls
- `Super + H`: Toggle switcher
- `Up` / `Down`, `J` / `K`, or Mouse Wheel: Select shell
- `1`–`9`: Quick-select shell by index
- `Enter` or Click: Switch shell
- `Esc`: Close switcher

## Managing Shells
- **Automatic:** Drop any Quickshell config into `~/.config/quickshell/<name>/shell.qml` and Hyprift detects it automatically.
- **List all shells:** `hyprift --list`
- **Add custom shell:** `hyprift --add <name> "<launch-command>"`
- **Remove custom shell:** `hyprift --remove <name>`

## Credits
Created by [@b1ond3d](https://github.com/b1ond3d?utm_source=chatgpt.com).

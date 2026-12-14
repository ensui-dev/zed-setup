# Zed Editor Setup on 42 Lisboa Cluster PCs (T2 iMac / Ubuntu X11)

Complete reference for installing, rendering, and configuring **Zed** natively on 42 cluster machines without `sudo` and within the 4.7 GB home directory quota.

---

## 1. Storage & Installation Notes
* **Home Quota (`~`):** 42 cluster PCs enforce a ~4.7 GB quota on `/home/$USER`. Ensure at least **600 MB** is free (`df -h ~`) before installing or updating Zed.
* **Installation Paths:**
  * App binary: `~/.local/zed.app/bin/zed`
  * Symlink: `~/.local/bin/zed`
  * 42 Header CLI: `~/.local/bin/inject_42h`
  * Config directory: `~/.config/zed/`
* **Safe Cache Cleanup (if disk fills up):**
  ```bash
  rm -rf ~/.local/share/zed/hang_traces ~/.local/share/zed/logs ~/.cache/google-chrome ~/.cache/mozilla
  ```

---

## 2. Native X11 Graphics Fix (T2 iMac / `llvmpipe`)
On T2 Intel iMacs booted into Ubuntu X11, `/dev/dri/renderD128` is unavailable, causing Zed to fall back to CPU software rendering (`llvmpipe`) with a transparent 32-bit X11 visual.

To force opaque OpenGL rendering natively on the Ubuntu compositor without Xephyr or GPU warning popups:

### Shell Alias (`~/.zshrc`)
```zsh
alias zed="ZED_ALLOW_EMULATED_GPU=1 EGL_PLATFORM=x11 VK_ICD_FILENAMES=/nonexistent ~/.local/bin/zed"
```

### Desktop Launcher (`~/.local/share/applications/dev.zed.Zed.desktop`)
Update `Exec=` lines to include:
```ini
Exec=env ZED_ALLOW_EMULATED_GPU=1 EGL_PLATFORM=x11 VK_ICD_FILENAMES=/nonexistent /home/mju-ferr/.local/zed.app/bin/zed %U
```

---

## 3. 42 Header (`inject_42h`) & Norminette LSP
* **Extensions (`auto_install_extensions`):** `norminette` (`DavidLee18/zed_norminette`), `make`, `html`, `toml`, `tokyo-night`.
* **Header CLI (`DavidLee18/inject_42h`):** Compiled with `--locked` (for Cargo 1.75 compatibility) into `~/.local/bin/inject_42h`.
* **Behavior:** Saving any `.c` or `.h` file (`Ctrl + S`) automatically injects/updates the 42 Lisboa header (`mju-ferr@42lisboa.com`, `offset: 0` for WET / `1` for WEST) and displays inline Norminette diagnostics.

---

## 4. Configuration Files (`~/.config/zed/`)

### `settings.json` Highlights
* **Theme & UI:** `Tokyo Night` dark theme, permanent top menu bar (`show_menus: true`), left-docked file explorer / Git / outline panels, bottom terminal dock, and all AI features disabled (`"disable_ai": true`).
* **Language Formatting Rules:**
  * **C / C++ / Makefile:** 4-space hard tabs (`\t`), 80-column guide, `format_on_save: "off"`.
  * **Python:** 4-space soft tabs (spaces), 88-column guide, `format_on_save: "on"`.
  * **Rust / Go:** 4-space indentation (spaces for Rust, tabs for Go), 100-column guide, `format_on_save: "on"`.
  * **HTML / JS / TS / TSX (React):** 2-space soft tabs, `format_on_save: "on"`.

### `tasks.json` & `keymap.json` Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `F1` or `Alt + /` | Open searchable Keymap Helper (`zed::OpenKeymap`) |
| `Ctrl + Shift + P` | Command Palette |
| `Ctrl + P` | Quick Open File |
| `Ctrl + B` | Toggle Left File Explorer |
| ``Ctrl + ` `` | Toggle Bottom Terminal |
| `Alt + N` | Run `norminette` on workspace |
| `Alt + M` | Run `make` in workspace |
| `Alt + Shift + T` | Open Task Runner (`make re`, `make fclean`, single-file `norminette`) |
| `F12` / `F2` | Go to Definition / Rename Symbol |

---

## 5. Apple Magic Keyboard `F1–F12` Remap (`~/.Xmodmap`)
Maps the top-row media keys to standard `F1–F12` keys without needing `Fn` (auto-loaded via `~/.zshrc`):
```text
keycode 192 = F1
keycode 193 = F2
keycode 173 = F7
keycode 172 = F8
keycode 171 = F9
keycode 121 = F10
keycode 122 = F11
keycode 123 = F12
```
*(Note: `F4–F6` already emit native function keycodes; `F3` emits `Ctrl + Up` at the hardware level).*

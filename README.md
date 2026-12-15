# sai-hyprland-rice

Portable dotfiles for a Hyprland desktop: **Hyprland**, **Noctalia Shell**, **Kitty**, **hypridle**, **fastfetch**, and **fish**.

Run `install.sh` on a fresh machine, then set your own wallpaper and
avatar in Noctalia.

## Features

- Catppuccin theme with the `Oxocarbon` community palette, applied to Kitty,
  Hyprland borders, and cava through Noctalia templates.
- Kitty config including the generated Noctalia theme (`themes/noctalia.conf`).
- Everything lives in a single `hyprland.lua` — edited directly.
- `hypridle.conf` with idle dimming, lock, and suspend rules.
- fastfetch preset with braille art and the Noctalia color theme.
- fish config with `starship` prompt and syntax colors.
- Display-agnostic monitor config (`preferred` / `auto`).
- Existing configs are backed up with a timestamp before anything is replaced.

## Requirements

Install these first:

- Hyprland (with Lua config support)
- Noctalia Shell
- Kitty
- `hypridle` and `hyprlock`
- `fastfetch` and `fish`
- `starship` (used by `fish/config.fish`)
- `spoofdpi` — optional, only if you use the SpoofDPI toggle
- `nano` — used by the quick config-edit keybinds (`SUPER+H`, `SUPER+K`, `SUPER+SHIFT+H`)
- `Cousine Nerd Font` (used by `kitty.conf`)

Keybinds and idle rules also reference these; missing ones simply won't work
until installed: `yazi`, `brave-origin`, `code`, `hyprsnipper`, `brightnessctl`,
`loginctl` (systemd), and `playerctl` / `wpctl` (PipeWire) for media/volume keys.

## Install

```bash
git clone https://github.com/sai-TRY/sai-hyprland-rice.git
cd sai-hyprland-rice
chmod +x install.sh
./install.sh
```

Then log out and back in (or reboot) so Hyprland, Noctalia, and hypridle reload.

The script copies configs into place and renames any existing ones to
`*.bak.<timestamp>` first, so your old setup is recoverable.

### Manual install

```bash
cp -a hyprland/. ~/.config/hypr/
cp -a kitty/. ~/.config/kitty/
mkdir -p ~/.local/state/noctalia
cp -a noctalia/settings.toml noctalia/state.toml noctalia/kwin-active-window.js ~/.local/state/noctalia/
cp -a noctalia/community-palettes/. ~/.local/state/noctalia/community-palettes/
mkdir -p ~/.config/fastfetch/themes ~/.config/fish
cp -a fastfetch/art.txt fastfetch/config.jsonc ~/.config/fastfetch/
cp -a fastfetch/themes/. ~/.config/fastfetch/themes/
cp -a fish/config.fish fish/fish_variables ~/.config/fish/
```

## What's in the repo

| Folder | Installed to | Contents |
| --- | --- | --- |
| `hyprland/` | `~/.config/hypr/` | `hyprland.lua`, `hypridle.conf`, Noctalia theme `noctalia.lua`, optional `spoofdpi.sh` |
| `kitty/` | `~/.config/kitty/` | `kitty.conf`, `kitty.conf.bak`, `current-theme.conf`, `themes/noctalia.conf` |
| `noctalia/` | `~/.local/state/noctalia/` | `settings.toml`, `state.toml`, `kwin-active-window.js`, `Oxocarbon` palette |
| `fastfetch/` | `~/.config/fastfetch/` | `config.jsonc`, `art.txt`, `themes/noctalia.jsonc` |
| `fish/` | `~/.config/fish/` | `config.fish`, `fish_variables` |

Noctalia keeps its real settings in `~/.local/state/noctalia/`
(`~/.config/noctalia/` is unused), which is why the config lives there.

`install.sh` starts `noctalia --daemon` and `hypridle` from `hyprland.lua` on
Hyprland startup.

## Customize

- **Keybinds / apps:** edit `hyprland/hyprland.lua`. The `terminal`,
  `fileManager`, and `menu` variables at the top are the usual starting point;
  keybinds are further down.
- **Monitor:** the `hl.monitor({ ... })` block is generic. Set `output`,
  `mode`, `position`, and `scale` for your display.
- **Idle behavior:** edit `hyprland/hypridle.conf` timeouts and commands.
- **Proxy:** the `*_proxy` lines in `hyprland.lua` are commented out — enable
  them only if you actually run a local proxy on port 8080.
- **Theme:** `noctalia/settings.toml` selects the builtin theme and community
  palette; `kitty/themes/noctalia.conf` and `fastfetch/themes/noctalia.jsonc`
  hold the matching colors.
- **fastfetch:** `fastfetch/config.jsonc` is a plain copy of the preset (your
  live one was a symlink into `~/.local/share/fastfetch/presets/`). The art path
  uses `~`, so it works for any user.
- **fish:** `fish/config.fish` needs `starship`; to make fish your login shell,
  run `chsh -s "$(command -v fish)"` separately — the installer does not do it.
- **Wallpaper/avatar:** intentionally not bundled — choose your own in Noctalia
  settings. Cached/downloadable Noctalia data is also left out and regenerated.

## Keybinds

`SUPER` is the Windows/Super key. All binds live in `hyprland/hyprland.lua`.

### Apps and windows

| Bind | Action |
| --- | --- |
| `SUPER + Q` | Open terminal (kitty) |
| `SUPER + W` | Close focused window |
| `SUPER + M` | Exit Hyprland |
| `SUPER + E` | Open yazi file manager in kitty |
| `SUPER + V` | Open VS Code |
| `SUPER + B` | Open brave-origin |
| `SUPER + SPACE` | Toggle Noctalia launcher panel |
| `ALT + V` | Toggle Noctalia clipboard panel |
| `SUPER + S` | Open Noctalia settings |
| `Print` | Screenshot with hyprsnipper |
| `SUPER + D` | Toggle floating window |
| `SUPER + P` | Toggle pseudo window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + A` | Toggle split layout (dwindle) |
| `SUPER + drag LMB` / `SUPER + drag RMB` | Move / resize window |

### Workspaces

| Bind | Action |
| --- | --- |
| `SUPER + 1..0` | Switch to workspace 1-10 (`0` = workspace 10) |
| `SUPER + SHIFT + 1..0` | Move focused window to workspace 1-10 |
| `SUPER + ←/→` | Focus window left / right |
| `SUPER + ↑/↓` | Focus window up / down |
| `SUPER + CTRL + ←/→` | Previous / next workspace |
| `SUPER + SHIFT + CTRL + ←/→` | Move window to previous / next workspace |
| `SUPER + scroll` | Next / previous workspace |

### Session and power

| Bind | Action |
| --- | --- |
| `SUPER + L` | Lock session |
| `SUPER + SHIFT + L` | Suspend |
| `SUPER + Delete` | Shut down |
| `SUPER + SHIFT + Delete` | Reboot |
| `SUPER + Insert` | Log out |

### Quick config editing (nano)

| Bind | Opens |
| --- | --- |
| `SUPER + H` | `~/.config/hypr/hyprland.lua` |
| `SUPER + K` | `~/.config/kitty/kitty.conf` |
| `SUPER + SHIFT + H` | `~/.config/hypr/hypridle.conf` |

### Multimedia keys

| Key | Action |
| --- | --- |
| Volume up / down, mute, mic mute | `wpctl` volume control |
| Brightness up / down | `brightnessctl` |
| Next / previous / play-pause | `playerctl` |

Two binds are commented out by default: the scratchpad (`SUPER + S` / `SUPER + SHIFT + S` variants) and the optional `SUPER + SHIFT + P` SpoofDPI toggle. Uncomment them in `hyprland.lua` if you want them.

## Optional: SpoofDPI proxy

The installer places `spoofdpi.sh` in `~/.config/hypr/` but does **not** start
it. Opt in manually:

```bash
~/.config/hypr/spoofdpi.sh on      # start proxy and set env vars
~/.config/hypr/spoofdpi.sh off     # stop it and clear env vars
~/.config/hypr/spoofdpi.sh toggle  # or uncomment the keybind in hyprland.lua
~/.config/hypr/spoofdpi.sh status
```

- The default command is `spoofdpi serve`, which listens on `127.0.0.1:8080`.
- If raw packets need root, set `SPOOFDPI_CMD="sudo spoofdpi serve"` before
  calling the script, or grant `cap_net_raw` to the `spoofdpi` binary.
- Only newly launched apps inherit the proxy — restart already-running ones.
- The `*_proxy` lines in `hyprland.lua` remain commented; the script sets them
  at runtime. Uncomment those lines instead if you want the proxy always on.

## License

MIT — see [LICENSE](LICENSE). Feel free to use, modify, and share these configs.

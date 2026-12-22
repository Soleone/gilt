# Gilt

A dark theme of cool obsidian, warm parchment, sovereign gold, and restrained jewel tones. For Omarchy, terminals, editors and more, all generated from one palette.

![Gilt desktop screenshot](screenshot.png)

**[Preview it in your browser](https://gilt.soleone.xyz)**: the palette on a mock Omarchy desktop, all seven wallpapers and the unlock screen.

Black stone and charcoal architecture, with parchment and ivory lettering kept clear against the dark. Accented by gold metalwork, with copper, jade, verdigris, lapis, amethyst, and bronze as quieter selective touches.

![Gilt preview](preview.png)

## Install

### Omarchy

```bash
omarchy theme install https://github.com/Soleone/gilt.git
```

### Other apps

Every app theme lives in `apps/`, laid out the way the app expects. Clone the repo once, then copy what you use:

```bash
git clone https://github.com/Soleone/gilt.git && cd gilt
```

| App | Install |
| --- | --- |
| Ghostty | `cp apps/ghostty/themes/Gilt ~/.config/ghostty/themes/`, then `theme = Gilt` |
| WezTerm | `cp apps/wezterm/Gilt.toml ~/.config/wezterm/colors/`, then `config.color_scheme = "Gilt"` |
| Helix | `cp apps/helix/themes/gilt.toml ~/.config/helix/themes/`, then `theme = "gilt"` |
| VS Code | `cd apps/vscode && npx @vscode/vsce package && code --install-extension gilt-theme-0.1.0.vsix`, then pick **Gilt** |
| Unreal Engine 5 | Import [`apps/unreal-engine/Gilt.json`](apps/unreal-engine/Gilt.json) under **Editor Preferences → Appearance → Active Theme** (see below) |
| bat | `cp apps/bat/themes/Gilt.tmTheme "$(bat --config-dir)/themes/" && bat cache --build`, then `--theme=Gilt` |
| Starship | merge `apps/starship/gilt-palette.toml` into `~/.config/starship.toml`, or use the full example `apps/starship/starship.toml` |
| Claude Code | `mkdir -p ~/.claude/themes && cp apps/claude-code/gilt.json ~/.claude/themes/`, then pick **Gilt** in `/theme` |
| Pi | `cp apps/pi/gilt.json ~/.pi/agent/themes/`, then choose the `gilt` theme |
| Pi Roam | `cp -r apps/pi-roam ~/.config/pi/server/default/plugins/soleone.gilt-theme`, then enable **Gilt Theme** on the **Plugins** page (ships off by default) |
| OpenClaw | Import [`apps/openclaw/gilt.json`](apps/openclaw/gilt.json) with the agent's `theme` tool, then select **Gilt** (see below) |
| tuios | `cp apps/tuios/gilt.json ~/.config/tuios/themes/` |
| Collie | Open [`themes/gilt.collie-theme.json`](themes/gilt.collie-theme.json) raw, copy it, then **Settings → Appearance → Theme → Paste** (or **Import** the downloaded file). Dark only: pin **Dark** in the same screen |
| shadcn / tweakcn | `npx shadcn@latest add https://tweakcn.com/r/themes/cmutkrptf000004i93eajenbn`, or open it on [tweakcn](https://tweakcn.com/themes/cmutkrptf000004i93eajenbn) |

**Neovim** loads straight from the repo with any plugin manager, for example lazy.nvim:

```lua
{ "Soleone/gilt", lazy = false, priority = 1000, config = function() vim.cmd.colorscheme("gilt") end }
```

### OpenClaw

The generated [`apps/openclaw/gilt.json`](apps/openclaw/gilt.json) is an OpenClaw personal theme definition with dark and light palettes. Ask your OpenClaw agent:

> Read `apps/openclaw/gilt.json` from this checkout. Use the `theme` tool to import it with `id: "gilt"`, `definition` set to the parsed JSON, `apply: true`, and `mode: "dark"`.

This saves and activates `user/gilt` for your profile, without a plugin or Gateway restart. Select **Gilt** in appearance settings afterward to switch between dark, light, and system mode. After regenerating the theme, repeat the import with the same ID to update the saved copy. The file is the definition itself, not a complete tool-call payload.

OpenClaw uses `accent` for heading and link text as well as controls, unlike shadcn's selection-surface token. This target therefore uses sovereign gold in dark mode and a deeper bronze in light mode, with contrasting text on filled accent controls. Keep **Accent color** on **Theme default** to use these colors; a manually selected swatch overrides them.

### Unreal Engine 5 on Windows

1. In Unreal Editor, go to **Edit → Editor Preferences → General → Appearance**.
2. Next to **Active Theme**, click **Import a theme from a file on your computer** and open [`apps/unreal-engine/Gilt.json`](apps/unreal-engine/Gilt.json). Select **Gilt** in the dropdown if it isn't already active.

If importing fails or you're replacing an older Gilt export, close the editor, copy `Gilt.json` into `%LOCALAPPDATA%\UnrealEngine\Slate\Themes` (create the folder if needed), and reopen the editor. Select **Dark** in the same dropdown to switch back. This changes the editor's Slate colors, not your game or project assets.

## In every app

Real screenshots of each app running its Gilt theme. Ghostty and WezTerm supply the terminal colours behind the terminal apps.

<details>
<summary>Open the app gallery</summary>

<table>
<tr>
<td><b>Neovim</b><br><img loading="lazy" width="420" alt="Gilt in Neovim" src="screenshots/neovim.webp"></td>
<td><b>Helix</b><br><img loading="lazy" width="420" alt="Gilt in Helix" src="screenshots/helix.webp"></td>
</tr>
<tr>
<td><b>VS Code</b><br><img loading="lazy" width="420" alt="Gilt in VS Code" src="screenshots/vscode.webp"></td>
<td><b>bat</b><br><img loading="lazy" width="420" alt="Gilt in bat" src="screenshots/bat.webp"></td>
</tr>
<tr>
<td><b>Claude Code</b><br><img loading="lazy" width="420" alt="Gilt in Claude Code" src="screenshots/claude-code.webp"></td>
<td><b>Pi</b><br><img loading="lazy" width="420" alt="Gilt in Pi" src="screenshots/pi.webp"></td>
</tr>
<tr>
<td><b>Starship</b><br><img loading="lazy" width="420" alt="Gilt Starship prompt" src="screenshots/starship.webp"></td>
<td><b>tuios</b><br><img loading="lazy" width="420" alt="Gilt in tuios" src="screenshots/tuios.webp"></td>
</tr>
<tr>
<td><b>shadcn / tweakcn</b><br><img loading="lazy" width="420" alt="Gilt on tweakcn" src="screenshots/tweakcn.webp"></td>
<td></td>
</tr>
</table>

</details>

## Palette at a glance

![Gilt theme palette](palette.svg)

| Material | Hex | Role |
| --- | --- | --- |
| Obsidian | `#0D0F12` | Main desktop and application background |
| Deep obsidian | `#050607` | Deepest background and recesses |
| Raised stone | `#181B20` | Raised panels and lighter surfaces |
| Parchment | `#D8D1C0` | Primary text and operators |
| Light parchment | `#E6DECB` | Raised and secondary emphasis, quotes |
| Bright ivory | `#F5EBD2` | Cursor, types, builtins like `self`, selected text |
| Dusty taupe | `#716957` | Dividers, borders, muted UI |
| Sovereign gold | `#D4AF37` | Focus, borders, active states, headings |
| Gold in shadow | `#342D1B` | Selection background and low gold surfaces |
| Oxblood | `#BC6060` | Keywords and urgent states |
| Copper | `#C27B48` | String escapes, inline code, and warm contrast |
| Jade | `#7FA37A` | Success states |
| Verdigris | `#72A5A4` | Link URLs and cool contrast |
| Lapis | `#6F8FAF` | Navigation and cool contrast |
| Amethyst | `#9A7AA0` | Structural emphasis |
| Bronze | `#8A6240` | Supporting earth tone and metal detail |

In code, keywords are oxblood, functions bright gold (`#E7C968`), variables bright lapis (`#8FAECC`), and strings, numbers and constants bright jade (`#9DBB8E`). Comments use a slightly lighter muted taupe (`#918977`) so they stay readable. Every app takes its colours from the same roles in [`roles.toml`](roles.toml), so a string is bright jade in Helix, Neovim, VS Code, bat and Pi alike.

## Wallpapers

The first wallpaper is the default. The six alternatives follow the order in which they were created in the active Gilt setup, from oldest to newest. Every wallpaper is a 3840 × 2160 JPEG and can be cycled with `Super + Ctrl + Space` or `omarchy theme bg next`.

<details>
<summary>Open the wallpaper gallery</summary>

<table>
<tr>
<td><img loading="lazy" width="420" alt="Sovereign Estate wallpaper" src="backgrounds/01-sovereign-estate.jpg"></td>
<td><img loading="lazy" width="420" alt="Oratory 01 wallpaper" src="backgrounds/02-oratory-01.jpg"></td>
</tr>
<tr>
<td><img loading="lazy" width="420" alt="Oratory 02 wallpaper" src="backgrounds/03-oratory-02.jpg"></td>
<td><img loading="lazy" width="420" alt="Oratory 03 wallpaper" src="backgrounds/04-oratory-03.jpg"></td>
</tr>
<tr>
<td><img loading="lazy" width="420" alt="Oratory 04 wallpaper" src="backgrounds/05-oratory-04.jpg"></td>
<td><img loading="lazy" width="420" alt="Oratory 05 wallpaper" src="backgrounds/06-oratory-05.jpg"></td>
</tr>
<tr>
<td><img loading="lazy" width="420" alt="Oratory 06 wallpaper" src="backgrounds/07-oratory-06.jpg"></td>
<td></td>
</tr>
</table>

</details>

| Slot | File | Character |
| --- | --- | --- |
| 01 | [`sovereign-estate`](backgrounds/01-sovereign-estate.jpg) | The primary estate: a moonlit high palace, bridge, lake, and mountain court |
| 02 | [`oratory-01`](backgrounds/02-oratory-01.jpg) | A solitary dark keep above the evening valley |
| 03 | [`oratory-02`](backgrounds/03-oratory-02.jpg) | A quiet reflecting court beside still water |
| 04 | [`oratory-03`](backgrounds/04-oratory-03.jpg) | A pale marble approach in open evening light |
| 05 | [`oratory-04`](backgrounds/05-oratory-04.jpg) | A bright elevated view of the gilded estate |
| 06 | [`oratory-05`](backgrounds/06-oratory-05.jpg) | The red watchtower and bridge at blue hour |
| 07 | [`oratory-06`](backgrounds/07-oratory-06.jpg) | A wide final view of the estate across the lake |

## Unlock screen

Gilt includes a matching unlock screen.

![Gilt unlock screen preview](preview-unlock.png)

## Customize

Double-click your current wallpaper to open the wallpaper selector.

Edit the palette in `colors.toml`, then reapply it:

```bash
omarchy theme refresh
```

To change the other apps, edit `colors.toml` or `roles.toml` and regenerate. The files in `apps/`, `lua/gilt/palette.lua` and the VS Code package are generated from `templates/` or copied from `static/`, so edit those sources rather than the outputs (JSON and plist formats cannot carry a do-not-edit comment).

```bash
python3 scripts/build.py             # regenerate every app
python3 scripts/build.py --check     # fail if anything is stale
python3 scripts/build.py --contrast  # WCAG contrast of every text role
```

After a palette change, retake the app screenshots. Both scripts need Docker; the browser one also needs agent-browser, zip and FFmpeg.

```bash
scripts/screenshots/capture.sh   # terminal apps, recorded with VHS (one .tape per app)
scripts/screenshots/browser.sh   # VS Code and tweakcn
```

## License

Gilt is released under the [MIT License](LICENSE).

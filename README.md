# Velunori Bar

A floating bar for Omarchy in two layouts, using the independent Velunori Library.

![Appearance settings with the Island and Orbit layouts](docs/preview.png)

## Features

- Uses native Omarchy icon metrics; the Appearance button shares the system icon slot and balanced capsule padding. Native style tokens are never overridden.

- **Island** groups your existing widgets in one centred capsule; **Orbit** splits left, centre and right into three floating capsules.
- Appearance settings with drawn previews, a live preview on the desktop, three accents (Lavender, Mint, Pearl), an animation switch, and Apply / Cancel.
- With the standalone Velunori theme active, Apply also synchronizes the saved accent to Chromium through Omarchy’s existing browser policy helper. Preview/Cancel leave Chromium unchanged.
- Your widget order and widget settings stay in Omarchy's own `bar.layout`; switching back to the original bar keeps them.
- A shared vector brand mark and logotype, with accent and monochrome exports. The menu launcher uses it in place of the Omarchy glyph. See [library branding](https://github.com/Velunori/lib/blob/main/docs/branding.md) and the [library identity sheet](https://github.com/Velunori/lib/blob/main/docs/branding.png).
- Built-in workspaces are drawn as dots with an accent pill for the active one.
- Panels can opt into centering on their Island/Orbit capsule instead of the clicked icon, while staying within screen edges.
- Uses the shared `Velunori/lib` design kit; other plugins do not depend on this bar.

## Requirements

Omarchy with the shell plugin API, Python 3 and Velunori Library API 1 (version 1.x). Install the library first. Developed against **Omarchy 4.0.6-1**.

## Install

```bash
bash bar/scripts/install-local.sh
```

The installer backs up `shell.json`, links this checkout into `~/.config/omarchy/plugins/velunori.bar` and enables the bar. It refuses to overwrite another installation and changes no packaged Omarchy files.

Return to the original bar at any time; the widget layout and your Velunori preferences are kept:

```bash
omarchy plugin enable omarchy.bar
```

## Use

Click the settings icon in the bar, or run `omarchy-shell velunori settings`. With Control Center installed the icon opens it; without it, the icon opens the appearance editor. Selecting a layout previews it immediately. Apply saves it; Cancel, Escape or closing the panel discards the preview.

Chromium receives a dark graphite seed with an 18% accent tint and derives its own shades from it; this is not an exact replacement of every browser surface. Synchronization needs Omarchy’s existing passwordless permission for `/usr/bin/omarchy-theme-set-browser-policy`. A failure appears in Appearance; `omarchy-shell velunori appearanceStatus` reports its status. No browser profile files are edited, and other Omarchy themes keep their own browser colors. Omarchy’s policy helper also updates other installed Chromium-family browsers that have its managed policy directory.

Settings are stored under `bar.velunori` in `shell.json`:

```json
{ "style": "island", "accent": "lavender", "motion": true }
```

## For plugin authors

All plugins import the shared kit from the real sibling `lib/` directory. The bar contains only bar behavior and consumes the library like any other plugin. See [the migration notes](docs/library-migration.md).

The library's `scripts/compose-preview.sh <screenshot> <docs/preview.png>` produces the preview image used at the top of every Velunori README.

## Development

```bash
bash scripts/check.sh
VELUNORI_PREVIEW_PATH=docs/settings-preview.png bash scripts/check.sh
bash ../lib/scripts/compose-preview.sh docs/settings-preview.png docs/preview.png
```

With `VELUNORI_PREVIEW_PATH`, the check also renders the Appearance editor offscreen, as shown in the settings panel. It reads no live settings.

Checks cover the browser accent bridge with temporary profiles and mocked privileged commands, the settings lifecycle, normalisation, collision thresholds and QML lint. They run headlessly and do not verify layer-shell placement, input masks, shell IPC or persistence through the real host; those need a look in the desktop session.

## Limits

- Top and bottom bars, one per monitor. A side bar configured earlier is drawn at the top while Velunori is active.
- Orbit falls back to a joined capsule when its sections would overlap; oversized contents can be dragged horizontally.
- Third-party widgets that need private host services may behave differently, because replacement bars receive narrower capabilities from Omarchy.
- The installed Quickshell build has a known scanner race that can crash the shell. The evidence and the remaining host-package blocker are in [docs/stability.md](docs/stability.md).

## Velunori plugins

Velunori is a set of independent plugins for the [Omarchy](https://omarchy.org) shell. Install only the ones you want; each lives in its own repository and can be removed without touching the others.

| Plugin | What it is |
| --- | --- |
| **bar** (this repository) | The optional Island and Orbit floating bars |
| [clock](https://github.com/velunori/clock) | Clock in the bar with a month calendar |
| [control-center](https://github.com/velunori/control-center) | Sound, displays, network, capture and reminders in one panel |
| [notifications](https://github.com/velunori/notifications) | Notification cards and a session history |
| [menu](https://github.com/velunori/menu) | The Omarchy command menu as a two-pane panel |
| [update](https://github.com/velunori/update) | A window for `omarchy update` with release notes and live progress |
| [weather](https://github.com/velunori/weather) | Weather in the bar with a forecast panel |
| [lockscreen](https://github.com/velunori/lockscreen) | Serene lock screen using Omarchy's session lock and authentication |
| [plugins](https://github.com/Velunori/plugins) | Manage suite modules, installed plugins and the Omarchy Marketplace |

## Contributing

Read the organization’s [contributor guide](https://github.com/Velunori/.github/blob/main/CONTRIBUTING.md), [plugin-author guide](https://github.com/Velunori/.github/blob/main/docs/plugin-authoring.md), and [suite inclusion process](https://github.com/Velunori/.github/blob/main/docs/suite-inclusion.md). The authoring guide includes a minimal example and distinguishes the prepared library migration from published branches. These shared documents are being prepared locally alongside this change.

## License

MIT, see [LICENSE](LICENSE). The widget host is adapted from Omarchy's MIT-licensed bar; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

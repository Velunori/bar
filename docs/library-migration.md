# Core → Bar, shared kit → Library

The canonical bar repository is now `bar`, plugin ID `velunori.bar`, version 0.5.0. It contains bar layout, workspace/tray rendering and browser accent integration. Shared UI primitives are owned by `lib` (`velunori.lib`, API 1 / version 1.x).

The real source directories are siblings:

```text
Velunori/
  lib/
  bar/
  clock/
  control-center/
  ...
```

All consumers import `../lib/kit` (or the corresponding nested relative path). There is no `velunori.lib` directory alias. A copied install keeps a real `lib/` dependency beside the plugin directories; development source checkouts use their real sibling `lib/`. Installers validate that physical layout rather than creating aliases.

Install the library before the bar. Installing only the library must not register or activate a bar. Installing the bar is optional for all feature plugins. The bar-specific appearance controls are available only while Floating Bars is active; standalone feature controls retain the stock host's APIs and shared default styling.

## Migrating from core

Earlier releases shipped one `core` plugin (`velunori.core`) that held both the bars and the shared kit. It is retired. Plugins that still import `../velunori.core/kit` must be updated to `../lib/kit` together with an installed library; mixing the two layouts fails to load.

To migrate an existing desktop, back up `${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/shell.json`, switch to the stock bar (`omarchy plugin enable omarchy.bar`), and remove or disable the old Velunori plugins following their restore instructions. Then install the current suite with the [Velunori installer](https://github.com/Velunori/velunori#install), selecting `bar` only if you want Floating Bars. Calendar data is kept. Verify the shell afterwards; no migration step locks the session, authenticates or runs a system update.

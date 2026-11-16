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

This refactor is prepared in isolated source checkouts. The old `core/` checkout remains unchanged. The workspace owner has removed its `velunori.core` alias; it must not be recreated. Older live consumer sources still import that path and need coordinated migration before reloading. Do not remove those paths until every installed consumer has been migrated. The GitHub repository rename and deployment to the desktop are separate from local preparation; public URLs have not been renamed yet.

Before migrating a desktop, back up shell configuration, move all selected consumers and their shared library together, update the selected bar ID from `velunori.core` to `velunori.bar` only if Floating Bars is desired, and verify the native shell. Do not remove the old paths while links or imports still depend on them. No real migration, theme activation, lock/authentication or system update is performed by development checks.

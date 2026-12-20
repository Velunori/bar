#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd -P)
lib_dir="${VELUNORI_LIB_PATH:-$(dirname "$root")/lib}"
bash "$lib_dir/scripts/check-install.sh"
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s "$root/tests" -p 'test_*.py'
node "$root/tests/appearance-host.test.mjs"
node "$root/tests/workspaces.test.mjs"
node "$root/tests/layout45.test.mjs"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
chmod 700 "$work"
shell_root="${OMARCHY_PATH:-/usr/share/omarchy}/shell"
mkdir -p "$work/imports/qs"
case "${VELUNORI_TEST_LAYOUT:-copy}" in
  copy) mkdir "$work/bar" "$work/lib" ;;
  symlink)
    mkdir -p "$work/checkouts/bar" "$work/checkouts/lib"
    ln -s "$work/checkouts/bar" "$work/bar"
    ln -s "$work/checkouts/lib" "$work/lib" ;;
  *) echo "Unknown test layout" >&2; exit 1 ;;
esac
for module in Commons Ui; do
  ln -s "$shell_root/$module" "$work/imports/qs/$module"
  ln -s "$shell_root/$module" "$work/$module"
done
cp "$root/Bar.qml" "$root/BarModel.js" "$root/BrowserAccent.qml" "$work/bar/"
cp -r "$root/components" "$work/bar/components"
cp -r "$lib_dir/kit" "$lib_dir/components" "$lib_dir/design" "$lib_dir/assets" "$work/lib/"
/usr/lib/qt6/bin/qmllint -I "$work/imports" --unqualified info --missing-property info --incompatible-type info \
  "$work/bar/Bar.qml" "$work/bar/BrowserAccent.qml" "$work/bar/components/"*.qml > "$work/bar-lint.log" 2>&1 || { cat "$work/bar-lint.log"; exit 1; }
sed -e 's|"../components"|"bar/components"|' -e 's|"../lib/kit"|"lib/kit"|' "$root/tests/settings.qml" > "$work/shell.qml"
env -u DISPLAY -u WAYLAND_DISPLAY XDG_RUNTIME_DIR="$work" \
  QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME=generic QT_QUICK_BACKEND=software QT_QUICK_CONTROLS_STYLE=Basic \
  timeout 15s quickshell -p "$work/shell.qml" --no-color > "$work/ui.log" 2>&1 || { cat "$work/ui.log"; exit 1; }
cat "$work/ui.log"
rg -q SETTINGS_TEST_PASSED "$work/ui.log"
! rg -q 'SETTINGS_TEST_FAILED|Failed to load|ReferenceError|TypeError|Binding loop|Unable to assign' "$work/ui.log"
if [[ -n ${VELUNORI_PREVIEW_PATH:-} ]]; then
  VELUNORI_PREVIEW_PATH=$(realpath -m -- "$VELUNORI_PREVIEW_PATH")
  sed -e 's|"../lib/kit"|"lib/kit"|' "$root/tests/preview.qml" > "$work/preview.qml"
  env -u DISPLAY -u WAYLAND_DISPLAY XDG_RUNTIME_DIR="$work" VELUNORI_PREVIEW_PATH="$VELUNORI_PREVIEW_PATH" \
    QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME=generic QT_QUICK_BACKEND=software QT_QUICK_CONTROLS_STYLE=Basic \
    timeout 15s quickshell -p "$work/preview.qml" --no-color > "$work/preview.log" 2>&1 || { cat "$work/preview.log"; exit 1; }
  ! rg -q 'BAR_PREVIEW_FAILED|Failed to load|ReferenceError|TypeError|Unable to assign' "$work/preview.log" || { cat "$work/preview.log"; exit 1; }
  rg -q BAR_PREVIEW_SAVED "$work/preview.log"
fi

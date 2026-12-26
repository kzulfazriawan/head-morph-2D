#!/usr/bin/env bash
# Runs the plugin tests in a throwaway project.
#   tests/run_tests.sh            headless tests
#   tests/run_tests.sh --editor   also drives a real editor (needs a display, or xvfb-run)
# Set GODOT to your Godot 4.8 executable if it is not called "godot".
set -eu
GODOT="${GODOT:-godot}"
PLUGIN="$(cd "$(dirname "$0")/.." && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

mkdir -p "$WORK/addons/test"
cp -r "$PLUGIN"/plugin.cfg "$PLUGIN"/plugin.gd* "$PLUGIN"/src "$PLUGIN"/tests "$WORK/addons/test/"
write_project() {
	printf 'config_version=5\n\n[editor_plugins]\nenabled=PackedStringArray(%s)\n' "$1" > "$WORK/project.godot"
}
write_project '"res://addons/test/plugin.cfg"'
"$GODOT" --headless --path "$WORK" --import >/dev/null 2>&1
"$GODOT" --headless --path "$WORK" -s res://addons/test/tests/test_rig.gd

if [ "${1:-}" = "--editor" ]; then
	mkdir -p "$WORK/addons/editor_test"
	cp "$PLUGIN/tests/editor/editor_test.gd" "$WORK/addons/editor_test/"
	printf '[plugin]\nname="editor_test"\ndescription=""\nauthor=""\nversion="1"\nscript="editor_test.gd"\n' > "$WORK/addons/editor_test/plugin.cfg"
	write_project '"res://addons/test/plugin.cfg", "res://addons/editor_test/plugin.cfg"'
	touch "$WORK/run_editor_test"
	RUN=""
	if [ -z "${DISPLAY:-}" ]; then RUN="xvfb-run -a -s '-screen 0 1600x1000x24'"; fi
	eval "$RUN" '"$GODOT" --editor --path "$WORK" --rendering-driver opengl3 --audio-driver Dummy --resolution 1600x1000'
	echo "reopening the saved scene in a new process"
	"$GODOT" --headless --path "$WORK" -s res://addons/test/tests/editor/reopen_check.gd
	if [ -n "${SHOTS:-}" ]; then cp "$WORK"/editor_inspector*.png "$SHOTS"/; fi
fi

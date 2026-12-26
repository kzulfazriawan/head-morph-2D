# Tests

- `test_rig.gd`: headless tests of scaffolding, perspective, orientation, nose views, saving and 1.0 scenes.
- `editor/editor_test.gd`: drives the real Inspector panel, undo, saving and reopening.
- `editor/reopen_check.gd`: loads the editor-saved scene in a new process.
- `fixtures/v1_0_character.tscn`: scene produced by the 1.0 code. It expects the plugin at `res://addons/test/`.
- `check_docs.py`: internal links and API coverage.

```sh
GODOT=/path/to/godot tests/run_tests.sh --editor
python3 tests/check_docs.py
```

## Manual checks (not automated)
1. Select a rig, drag the pad with a real mouse: the face follows and the ring tracks the cursor.
2. Look over the panel with your own editor theme and scale.
3. Drag a texture from the FileSystem dock onto a nose picker.
4. Run your own character scene and change `perspective_x` from a script.

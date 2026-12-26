# Contributing

[Home](../index.md)

1. Keep data in resources, maths in the controller, node writes in the rig or switcher.
2. Make editor changes through `EditorUndoRedoManager`.
3. Add a `test_*` method to `tests/test_rig.gd` for each behaviour you change.
4. Run `tests/run_tests.sh --editor` before committing.
5. Update the API page for any member you add, then run `python3 tests/check_docs.py`.
6. Add a line to `CHANGELOG.md`.

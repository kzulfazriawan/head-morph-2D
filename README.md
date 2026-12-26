# test: 2D head rig plugin for Godot 4.8

Poses the parts of a 2D head with a Perspective X/Y control, and switches the nose between
middle, left and right views.

![Left, front and right views](docs/images/nose-switching.png)

## Install
Copy this folder to `res://addons/test/` in your project (keep the files directly inside it),
then enable **test** under Project > Project Settings > Plugins.

**Upgrading from 1.0?** Read [installation](docs/installation.md#upgrading-from-10) first.

## Documentation
Start at [docs/index.md](docs/index.md). Changes are in [CHANGELOG.md](CHANGELOG.md).

## Tests
`GODOT=/path/to/godot tests/run_tests.sh` (add `--editor` to drive a real editor).

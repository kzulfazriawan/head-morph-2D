# Installation

[Home](index.md)

Requirements: Godot 4.8. There are no other dependencies.

1. Put the plugin folder at `res://addons/test/`, so that `res://addons/test/plugin.cfg` exists.
2. Open Project > Project Settings > Plugins and enable **test**.
3. If class names such as `HeadRig2D` are not found, restart the editor so Godot rescans scripts.

## Upgrading from 1.0
Back up the project first, then replace the plugin folder and restart the editor.

For each existing `HeadRig2D`:

1. **Repair eyes and eyebrows.** 1.0 created them in the wrong place. Press **Create hierarchy**
   once. It moves them under `Eyes` and `Eyebrows`, adds missing sprites, and keeps your parts and
   tuned poses. This step cannot be undone with Ctrl+Z.
2. **Check node positions.** 1.0 saved the posed face into the scene. If you saved while
   Perspective X/Y or a layout slider was not zero, that offset is now part of the node positions
   (possibly several times over). The plugin cannot tell how much was added. Untick **Preview**,
   put the nodes where they belong, save, and tick **Preview** again.

The nose views are optional. A rig without a `nose_config` keeps its nose as before.

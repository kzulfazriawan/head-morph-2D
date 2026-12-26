# Coding conventions

[Home](../index.md)

- Tabs, static types, `snake_case` members, `PascalCase` classes, `_private` prefix.
- `@tool` on every script that runs in the editor.
- `##` doc comments on classes, members and functions.
- Class names start with `Head`. (`XYPads` predates this.)
- Do not name a type `Orientation`: it clashes with a built-in Godot enum.
- Connect one lambda per control; Godot rejects a second `bind()` of the same method on a signal.

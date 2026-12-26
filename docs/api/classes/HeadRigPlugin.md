# HeadRigPlugin

[API index](../index.md) · [Module: plugin](../modules/plugin.md)

- **Source:** `plugin.gd`
- **Extends:** `EditorPlugin`
- **Purpose:** Entry point listed in plugin.cfg. The script has no `class_name`; "HeadRigPlugin" is only the name of this page.
- **Depends on:** HeadRigInspector

**Members:** [Inspector](#inspector), [_inspector](#_inspector), [_enter_tree](#_enter_tree), [_exit_tree](#_exit_tree)

## Inspector

```gdscript
const Inspector: GDScript
```

The inspector script.

- **Kind:** constant
- **Type:** `GDScript`
- **Default:** `preload`

```gdscript
var inspector := Inspector.new()
```

## _inspector

```gdscript
var _inspector: EditorInspectorPlugin
```

Private. Kept so it can be removed.

- **Kind:** property (private)
- **Type:** `EditorInspectorPlugin`
- **Default:** `null`

```gdscript
# internal
```

## _enter_tree

```gdscript
func _enter_tree() -> void
```

Creates and registers the inspector.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `void`

```gdscript
# called by Godot
```

## _exit_tree

```gdscript
func _exit_tree() -> void
```

Removes the inspector.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `void`

```gdscript
# called by Godot
```

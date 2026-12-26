# HeadNoseSwitcher

[API index](../index.md) · [Module: nodes](../modules/nodes.md)

- **Source:** `src/nodes/head_nose_switcher.gd`
- **Extends:** `RefCounted`
- **Purpose:** Shows one nose view and records what it changed so it can be undone.
- **Depends on:** HeadNoseConfig, HeadNoseView

**Members:** [_visibility](#_visibility), [_textures](#_textures), [_warned](#_warned), [apply](#apply), [restore](#restore), [get_warnings](#get_warnings), [_target](#_target), [_find](#_find), [_has_texture](#_has_texture), [_restore_texture](#_restore_texture), [_release](#_release)

## _visibility

```gdscript
var _visibility := {}
```

Private. Node to its original visibility.

- **Kind:** property (private)
- **Type:** `Dictionary`
- **Default:** `{}`

```gdscript
# internal
```

## _textures

```gdscript
var _textures := {}
```

Private. Node to the texture a view replaced.

- **Kind:** property (private)
- **Type:** `Dictionary`
- **Default:** `{}`

```gdscript
# internal
```

## _warned

```gdscript
var _warned := {}
```

Private. Broken paths already reported.

- **Kind:** property (private)
- **Type:** `Dictionary`
- **Default:** `{}`

```gdscript
# internal
```

## apply

```gdscript
func apply(rig: Node, config: HeadNoseConfig, orientation: HeadPerspectiveController.FaceOrientation) -> void
```

Shows the view for an orientation, writing only values that differ. Falls back to middle, then to the default visual. If nothing is valid the nose is left as built.

- **Kind:** method
- **Parameters:** `rig` (`Node`): node that paths are relative to; `config` (`HeadNoseConfig`): null restores; `orientation` (`FaceOrientation`): view to show
- **Returns:** `void`

```gdscript
switcher.apply(rig, rig.nose_config, rig.get_orientation())
```

## restore

```gdscript
func restore() -> void
```

Puts visibility and textures back.

- **Kind:** method
- **Parameters:** none
- **Returns:** `void`

```gdscript
switcher.restore()
```

## get_warnings

```gdscript
static func get_warnings(rig: Node, config: HeadNoseConfig, nose_node: Node2D) -> PackedStringArray
```

Lists setup problems.

- **Kind:** method
- **Parameters:** `rig` (`Node`): path root; `config` (`HeadNoseConfig`): may be null; `nose_node` (`Node2D`): the nose part node, may be null
- **Returns:** `PackedStringArray`

```gdscript
var list := HeadNoseSwitcher.get_warnings(rig, rig.nose_config, rig.get_node("Nose"))
```

## _target

```gdscript
func _target(rig: Node, view: HeadNoseView, fallback: Node2D) -> Node2D
```

Private. Node a view draws on; null for a broken path, warning once.

- **Kind:** method (private)
- **Parameters:** `rig` (`Node`): path root; `view` (`HeadNoseView`): may be null; `fallback` (`Node2D`): default visual
- **Returns:** `Node2D or null`

```gdscript
# internal
```

## _find

```gdscript
func _find(rig: Node, path: NodePath) -> Node2D
```

Private. Safe node lookup.

- **Kind:** method (private)
- **Parameters:** `rig` (`Node`): path root; `path` (`NodePath`): may be empty
- **Returns:** `Node2D or null`

```gdscript
# internal
```

## _has_texture

```gdscript
static func _has_texture(node: Node2D) -> bool
```

Private. True for Sprite2D and Polygon2D.

- **Kind:** method (private)
- **Parameters:** `node` (`Node2D`): node
- **Returns:** `bool`

```gdscript
# internal
```

## _restore_texture

```gdscript
func _restore_texture(node: Node2D) -> void
```

Private. Returns a replaced texture.

- **Kind:** method (private)
- **Parameters:** `node` (`Node2D`): node
- **Returns:** `void`

```gdscript
# internal
```

## _release

```gdscript
func _release(node: Variant) -> void
```

Private. Restores a node and forgets it. Handles freed nodes.

- **Kind:** method (private)
- **Parameters:** `node` (`Variant`): node, possibly freed
- **Returns:** `void`

```gdscript
# internal
```

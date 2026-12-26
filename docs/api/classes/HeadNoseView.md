# HeadNoseView

[API index](../index.md) · [Module: components](../modules/components.md)

- **Source:** `src/components/head_nose_view.gd`
- **Extends:** `Resource`
- **Purpose:** One nose look: a node to show, a texture to use, or both.
- **Depends on:** none
- **Notes:** Both setters emit `changed`.

**Members:** [node_path](#node_path), [texture](#texture), [is_assigned](#is_assigned)

## node_path

```gdscript
@export_node_path('Node2D') var node_path: NodePath
```

Node2D shown for this view, relative to the rig. Empty uses the default visual.

- **Kind:** property
- **Type:** `NodePath`
- **Default:** `empty`

```gdscript
view.node_path = ^"Nose/Left"
```

## texture

```gdscript
@export var texture: Texture2D
```

Texture placed on the Sprite2D or Polygon2D while the view is active.

- **Kind:** property
- **Type:** `Texture2D`
- **Default:** `null`

```gdscript
view.texture = preload("res://nose_left.png")
```

## is_assigned

```gdscript
func is_assigned() -> bool
```

True when the view has a node path or a texture.

- **Kind:** method
- **Parameters:** none
- **Returns:** `bool`

```gdscript
if view.is_assigned(): pass
```

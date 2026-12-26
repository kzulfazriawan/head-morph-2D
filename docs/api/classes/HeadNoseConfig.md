# HeadNoseConfig

[API index](../index.md) · [Module: components](../modules/components.md)

- **Source:** `src/components/head_nose_config.gd`
- **Extends:** `Resource`
- **Purpose:** The three nose views of a character.
- **Depends on:** HeadNoseView, HeadPerspectiveController

**Members:** [default_visual_path](#default_visual_path), [middle](#middle), [left](#left), [right](#right), [view_for](#view_for), [_watch](#_watch), [_unwatch](#_unwatch)

## default_visual_path

```gdscript
@export_node_path('Node2D') var default_visual_path: NodePath = ^'Nose/Visual'
```

Visual used by views that name no node.

- **Kind:** property
- **Type:** `NodePath`
- **Default:** `^'Nose/Visual'`

```gdscript
config.default_visual_path = ^"Nose/Visual"
```

## middle

```gdscript
@export var middle: HeadNoseView
```

Front view, and the fallback for an unusable side view.

- **Kind:** property
- **Type:** `HeadNoseView`
- **Default:** `null`

```gdscript
config.middle = HeadNoseView.new()
```

## left

```gdscript
@export var left: HeadNoseView
```

Three-quarter-left view.

- **Kind:** property
- **Type:** `HeadNoseView`
- **Default:** `null`

```gdscript
config.left = HeadNoseView.new()
```

## right

```gdscript
@export var right: HeadNoseView
```

Three-quarter-right view.

- **Kind:** property
- **Type:** `HeadNoseView`
- **Default:** `null`

```gdscript
config.right = HeadNoseView.new()
```

## view_for

```gdscript
func view_for(orientation: HeadPerspectiveController.FaceOrientation) -> HeadNoseView
```

Returns the view stored for an orientation.

- **Kind:** method
- **Parameters:** `orientation` (`FaceOrientation`): which view
- **Returns:** `HeadNoseView or null`

```gdscript
var view := config.view_for(rig.get_orientation())
```

## _watch

```gdscript
func _watch(view: HeadNoseView) -> void
```

Private. Forwards a view's `changed` to the config.

- **Kind:** method (private)
- **Parameters:** `view` (`HeadNoseView`): may be null
- **Returns:** `void`
- **Notes:** Reference counted, so one view can fill two slots.

```gdscript
# internal
```

## _unwatch

```gdscript
func _unwatch(view: HeadNoseView) -> void
```

Private. Undoes `_watch`.

- **Kind:** method (private)
- **Parameters:** `view` (`HeadNoseView`): may be null
- **Returns:** `void`

```gdscript
# internal
```

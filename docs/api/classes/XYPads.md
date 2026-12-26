# XYPads

[API index](../index.md) · [Module: editors](../modules/editors.md)

- **Source:** `src/editors/xy_pad.gd`
- **Extends:** `Control`
- **Purpose:** Draggable two-axis pad used for Perspective X and Y.
- **Depends on:** none

**Members:** [picked](#picked), [value](#value), [snap](#snap), [snap_step](#snap_step), [_init](#_init), [_gui_input](#_gui_input), [_draw](#_draw)

## picked

```gdscript
signal picked(point: Vector2)
```

The user clicked or dragged. Both axes are -1 to 1, +Y up.

- **Kind:** signal
- **Parameters:** `point` (`Vector2`): chosen point

```gdscript
pad.picked.connect(func(p): print(p))
```

## value

```gdscript
var value: Vector2 = Vector2.ZERO
```

Where the ring is drawn. Call queue_redraw() after setting it.

- **Kind:** property
- **Type:** `Vector2`
- **Default:** `Vector2.ZERO`

```gdscript
pad.value = Vector2(0.5, 0)
```

## snap

```gdscript
var snap: bool = false
```

Lock picks to the grid.

- **Kind:** property
- **Type:** `bool`
- **Default:** `false`

```gdscript
pad.snap = true
```

## snap_step

```gdscript
var snap_step: float = 0.25
```

Grid spacing.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.25`

```gdscript
pad.snap_step = 0.5
```

## _init

```gdscript
func _init() -> void
```

Sets minimum size and cursor.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `void`

```gdscript
var pad := XYPads.new()
```

## _gui_input

```gdscript
func _gui_input(event: InputEvent) -> void
```

Turns mouse input into `picked`.

- **Kind:** method (private)
- **Parameters:** `event` (`InputEvent`): input
- **Returns:** `void`

```gdscript
# called by Godot
```

## _draw

```gdscript
func _draw() -> void
```

Draws axes, labels and ring.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `void`

```gdscript
# called by Godot
```

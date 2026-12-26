# HeadPerspectiveWeight

[API index](../index.md) · [Module: resources](../modules/resources.md)

- **Source:** `src/resources/head_perspective_math.gd`
- **Extends:** `Resource`
- **Purpose:** A change from the rest transform: offset, rotation and scale.
- **Depends on:** none

**Members:** [position](#position), [rotation_degrees](#rotation_degrees), [scale](#scale), [start](#start), [add](#add)

## position

```gdscript
@export var position: Vector2 = Vector2.ZERO
```

Offset in pixels. Negative Y is up.

- **Kind:** property
- **Type:** `Vector2`
- **Default:** `Vector2.ZERO`

```gdscript
w.position = Vector2(46, 0)
```

## rotation_degrees

```gdscript
@export var rotation_degrees: float = 0.0
```

Extra rotation in degrees, positive clockwise.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`

```gdscript
w.rotation_degrees = 4.0
```

## scale

```gdscript
@export var scale: Vector2 = Vector2.ONE
```

Size multiplier.

- **Kind:** property
- **Type:** `Vector2`
- **Default:** `Vector2.ONE`

```gdscript
w.scale = Vector2(0.9, 1.0)
```

## start

```gdscript
static func start(new_position: Vector2, new_rotation := 0.0, new_scale := Vector2.ONE) -> HeadPerspectiveWeight
```

Creates a pose in one line.

- **Kind:** method
- **Parameters:** `new_position` (`Vector2`): offset; `new_rotation` (`float`): degrees, default 0.0; `new_scale` (`Vector2`): default Vector2.ONE
- **Returns:** `HeadPerspectiveWeight`

```gdscript
var w := HeadPerspectiveWeight.start(Vector2(5, 0))
```

## add

```gdscript
func add(res: HeadPerspectiveWeight, weight: float = 1.0) -> void
```

Stacks another pose on this one. Position and rotation add; scale is multiplied by `lerp(1, res.scale, weight)`.

- **Kind:** method
- **Parameters:** `res` (`HeadPerspectiveWeight`): pose to add; null is ignored; `weight` (`float`): 0 to 1, default 1.0
- **Returns:** `void`

```gdscript
total.add(part.offset_left, 0.5)
```

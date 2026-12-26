# HeadPerspectiveController

[API index](../index.md) · [Module: nodes](../modules/nodes.md)

- **Source:** `src/nodes/head_perspective_controller.gd`
- **Extends:** `RefCounted`
- **Purpose:** The maths: smoothing, orientation with hysteresis, and pose mixing.
- **Depends on:** HeadPart, HeadPerspectiveWeight

**Members:** [FaceOrientation](#faceorientation), [SETTLE_DISTANCE](#settle_distance), [THRESHOLD_MARGIN](#threshold_margin), [current](#current), [step](#step), [resolve_orientation](#resolve_orientation), [eval](#eval)

## FaceOrientation

```gdscript
enum FaceOrientation { FRONT, THREE_QUARTER_LEFT, THREE_QUARTER_RIGHT }
```

Which view is shown. FRONT = 0, THREE_QUARTER_LEFT = 1, THREE_QUARTER_RIGHT = 2. Left and right are screen directions.

- **Kind:** enum

```gdscript
var o := HeadPerspectiveController.FaceOrientation.FRONT
```

## SETTLE_DISTANCE

```gdscript
const SETTLE_DISTANCE: float
```

Closer than this to the target counts as arrived.

- **Kind:** constant
- **Type:** `float`
- **Default:** `0.0005`

```gdscript
print(HeadPerspectiveController.SETTLE_DISTANCE)
```

## THRESHOLD_MARGIN

```gdscript
const THRESHOLD_MARGIN: float
```

Tolerance when comparing 32-bit vector values with thresholds.

- **Kind:** constant
- **Type:** `float`
- **Default:** `0.0001`

```gdscript
print(HeadPerspectiveController.THRESHOLD_MARGIN)
```

## current

```gdscript
var current: Vector2 = Vector2.ZERO
```

The smoothed X/Y.

- **Kind:** property
- **Type:** `Vector2`
- **Default:** `Vector2.ZERO`

```gdscript
print(controller.current)
```

## step

```gdscript
func step(target: Vector2, delta: float, speed: float) -> void
```

Moves `current` towards `target`, independent of frame rate.

- **Kind:** method
- **Parameters:** `target` (`Vector2`): wanted X/Y; `delta` (`float`): seconds; `speed` (`float`): 0 or less snaps
- **Returns:** `void`

```gdscript
controller.step(Vector2(1, 0), delta, 10.0)
```

## resolve_orientation

```gdscript
static func resolve_orientation(x: float, previous: FaceOrientation, enter: float, exit: float) -> FaceOrientation
```

Picks the orientation. A side is entered at |x| >= enter and kept while |x| >= exit.

- **Kind:** method
- **Parameters:** `x` (`float`): shown horizontal value; `previous` (`FaceOrientation`): last result; `enter` (`float`): clamped to at least 0.01; `exit` (`float`): clamped to 0..enter
- **Returns:** `FaceOrientation`

```gdscript
var o := HeadPerspectiveController.resolve_orientation(-0.6, HeadPerspectiveController.FaceOrientation.FRONT, 0.5, 0.4)
```

## eval

```gdscript
func eval(res: HeadPart) -> HeadPerspectiveWeight
```

Mixes the left or right pose and the up or down pose of a part by the size of each axis. Changes no nodes.

- **Kind:** method
- **Parameters:** `res` (`HeadPart`): the part
- **Returns:** `HeadPerspectiveWeight`

```gdscript
var pose := controller.eval(part)
```

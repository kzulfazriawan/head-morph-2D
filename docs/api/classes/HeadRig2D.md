# HeadRig2D

[API index](../index.md) · [Module: nodes](../modules/nodes.md)

- **Source:** `src/nodes/head_rig_2d.gd`
- **Extends:** `Node2D`
- **Purpose:** The node you add to a character. It holds the parts, the perspective target, layout adjustments and nose setup, and poses the child nodes every frame.
- **Depends on:** HeadPart, HeadPerspectiveController, HeadNoseSwitcher, HeadNoseConfig

**Members:** [layout_changed](#layout_changed), [perspective_changed](#perspective_changed), [orientation_changed](#orientation_changed), [parts](#parts), [preview](#preview), [controller_speed](#controller_speed), [perspective_x](#perspective_x), [perspective_y](#perspective_y), [adjustment_ear_spacing](#adjustment_ear_spacing), [adjustment_ear_height](#adjustment_ear_height), [adjustment_eye_spacing](#adjustment_eye_spacing), [adjustment_eye_height](#adjustment_eye_height), [adjustment_brow_spacing](#adjustment_brow_spacing), [adjustment_brow_height](#adjustment_brow_height), [adjustment_nose_height](#adjustment_nose_height), [adjustment_mouth_height](#adjustment_mouth_height), [orientation_enter_threshold](#orientation_enter_threshold), [orientation_exit_threshold](#orientation_exit_threshold), [nose_config](#nose_config), [_perspective](#_perspective), [_rest](#_rest), [_nose](#_nose), [_orientation](#_orientation), [get_orientation](#get_orientation), [get_current_perspective](#get_current_perspective), [apply](#apply), [reset](#reset), [_ready](#_ready), [_notification](#_notification), [_process](#_process), [_get_configuration_warnings](#_get_configuration_warnings), [_update_orientation](#_update_orientation), [_compose](#_compose), [_node](#_node), [_adjustment](#_adjustment)

## layout_changed

```gdscript
signal layout_changed
```

An `adjustment_*` value changed.

- **Kind:** signal
- **Parameters:** none

```gdscript
rig.layout_changed.connect(_refresh_ui)
```

## perspective_changed

```gdscript
signal perspective_changed
```

`perspective_x` or `perspective_y` was set to a new value. Fires for the target, not for each smoothing step.

- **Kind:** signal
- **Parameters:** none

```gdscript
rig.perspective_changed.connect(_refresh_pad)
```

## orientation_changed

```gdscript
signal orientation_changed(orientation: HeadPerspectiveController.FaceOrientation)
```

The displayed orientation changed.

- **Kind:** signal
- **Parameters:** `orientation` (`FaceOrientation`): the new orientation
- **Related:** get_orientation()

```gdscript
rig.orientation_changed.connect(func(o): print(o))
```

## parts

```gdscript
@export var parts: Array[HeadPart] = []
```

The list of parts the rig poses.

- **Kind:** property
- **Type:** `Array[HeadPart]`
- **Default:** `[]`
- **Related:** HeadPart, HeadRigScaffolder

```gdscript
print(rig.parts.size())
```

## preview

```gdscript
@export var preview: bool = true
```

When true the rig poses its parts. Turning it off puts every node back and restores nose visibility and textures.

- **Kind:** property
- **Type:** `bool`
- **Default:** `true`
- **Notes:** Also applies in the running game: with preview off the face is not posed.

```gdscript
rig.preview = false  # edit nodes by hand
```

## controller_speed

```gdscript
@export var controller_speed: float = 10.0
```

How fast the shown X/Y follows the target. 0 or less is instant.

- **Kind:** property
- **Type:** `float`
- **Default:** `10.0`
- **Related:** HeadPerspectiveController.step()

```gdscript
rig.controller_speed = 0.0
```

## perspective_x

```gdscript
@export_range(-1.0, 1.0, 0.01) var perspective_x: float = 0.0
```

Target horizontal view: -1 screen left, 0 front, 1 screen right.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** perspective_changed, orientation_changed
- **Notes:** Drives nose switching. Non-finite values are ignored. The range limits the Inspector only; scripts can set values outside it.

```gdscript
rig.perspective_x = -0.8
```

## perspective_y

```gdscript
@export_range(-1.0, 1.0, 0.01) var perspective_y: float = 0.0
```

Target vertical view: -1 down, 0 front, 1 up.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** perspective_changed
- **Notes:** Does not affect nose switching.

```gdscript
rig.perspective_y = 0.5
```

## adjustment_ear_spacing

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_ear_spacing: float = 0.0
```

Moves both ears outward (negative: together).

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_ear_spacing = 6.0
```

## adjustment_ear_height

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_ear_height: float = 0.0
```

Moves the ears vertically; positive is down.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_ear_height = 3.0
```

## adjustment_eye_spacing

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_eye_spacing: float = 0.0
```

Moves both eyes outward (negative: together).

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_eye_spacing = 12.0
```

## adjustment_eye_height

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_eye_height: float = 0.0
```

Moves the eyes vertically; positive is down.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_eye_height = -6.0
```

## adjustment_brow_spacing

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_brow_spacing: float = 0.0
```

Moves both eyebrows outward.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_brow_spacing = 4.0
```

## adjustment_brow_height

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_brow_height: float = 0.0
```

Moves the eyebrows vertically; positive is down.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_brow_height = -10.0
```

## adjustment_nose_height

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_nose_height: float = 0.0
```

Moves the nose part vertically; positive is down.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_nose_height = 8.0
```

## adjustment_mouth_height

```gdscript
@export_range(-150.0, 150.0, 1.0) var adjustment_mouth_height: float = 0.0
```

Moves the mouth vertically; positive is down.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.0`
- **Related:** layout_changed, _adjustment()
- **Notes:** Pixels, added on top of the perspective pose. Emits `layout_changed` when the value changes.

```gdscript
rig.adjustment_mouth_height = 5.0
```

## orientation_enter_threshold

```gdscript
@export_range(0.01, 1.0, 0.01) var orientation_enter_threshold: float = 0.5
```

The face becomes three-quarter when the shown |X| reaches this.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.5`
- **Related:** HeadPerspectiveController.resolve_orientation()

```gdscript
rig.orientation_enter_threshold = 0.6
```

## orientation_exit_threshold

```gdscript
@export_range(0.0, 1.0, 0.01) var orientation_exit_threshold: float = 0.4
```

The face returns to front when the shown |X| drops below this.

- **Kind:** property
- **Type:** `float`
- **Default:** `0.4`
- **Notes:** A value above the enter threshold is treated as equal to it, and a configuration warning is shown.

```gdscript
rig.orientation_exit_threshold = 0.45
```

## nose_config

```gdscript
@export var nose_config: HeadNoseConfig
```

The three nose views. When null the rig does not touch nose visibility or textures.

- **Kind:** property
- **Type:** `HeadNoseConfig`
- **Default:** `null`
- **Related:** HeadNoseConfig, HeadNoseSwitcher

```gdscript
rig.nose_config = preload("res://my_nose.tres")
```

## _perspective

```gdscript
var _perspective := HeadPerspectiveController.new()
```

Private. Smoothing and pose maths.

- **Kind:** property (private)
- **Type:** `HeadPerspectiveController`
- **Default:** `new instance`

```gdscript
# internal
```

## _rest

```gdscript
var _rest := {}
```

Private. Node to its authored position, rotation and scale.

- **Kind:** property (private)
- **Type:** `Dictionary`
- **Default:** `{}`
- **Notes:** Captured the first time a node is posed. Not serialized.

```gdscript
# internal
```

## _nose

```gdscript
var _nose := HeadNoseSwitcher.new()
```

Private. Shows the active nose view.

- **Kind:** property (private)
- **Type:** `HeadNoseSwitcher`
- **Default:** `new instance`

```gdscript
# internal
```

## _orientation

```gdscript
var _orientation: HeadPerspectiveController.FaceOrientation
```

Private. The orientation currently shown.

- **Kind:** property (private)
- **Type:** `FaceOrientation`
- **Default:** `FRONT`

```gdscript
# read it with get_orientation()
```

## get_orientation

```gdscript
func get_orientation() -> HeadPerspectiveController.FaceOrientation
```

Returns the orientation currently shown.

- **Kind:** method
- **Parameters:** none
- **Returns:** `FaceOrientation`

```gdscript
if rig.get_orientation() == HeadPerspectiveController.FaceOrientation.FRONT:
    pass
```

## get_current_perspective

```gdscript
func get_current_perspective() -> Vector2
```

Returns the smoothed X/Y currently shown.

- **Kind:** method
- **Parameters:** none
- **Returns:** `Vector2`

```gdscript
var shown := rig.get_current_perspective()
```

## apply

```gdscript
func apply() -> void
```

Writes rest + pose + adjustment to each part, returns removed parts to rest, then shows the nose view. Does nothing when `preview` is false.

- **Kind:** method
- **Parameters:** none
- **Returns:** `void`
- **Related:** _compose(), _node(), _adjustment()
- **Notes:** Called every frame by `_process`. It uses the current smoothed value and orientation; it does not advance them.

```gdscript
rig.apply()
```

## reset

```gdscript
func reset() -> void
```

Puts posed nodes back at rest and restores nose visibility and textures.

- **Kind:** method
- **Parameters:** none
- **Returns:** `void`
- **Notes:** The next frame poses them again while `preview` is true.

```gdscript
rig.reset()
```

## _ready

```gdscript
func _ready() -> void
```

Starts the shown X/Y at the saved target, so a saved side view appears without easing in.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `void`

```gdscript
# called by Godot
```

## _notification

```gdscript
func _notification(what: int) -> void
```

Calls `reset()` before the editor saves and `apply()` afterwards, so scenes store rest transforms.

- **Kind:** method (private)
- **Parameters:** `what` (`int`): notification id
- **Returns:** `void`

```gdscript
# called by Godot
```

## _process

```gdscript
func _process(delta: float) -> void
```

Advances smoothing, updates orientation and applies the pose.

- **Kind:** method (private)
- **Parameters:** `delta` (`float`): seconds since the last frame
- **Returns:** `void`

```gdscript
# called by Godot
```

## _get_configuration_warnings

```gdscript
func _get_configuration_warnings() -> PackedStringArray
```

Reports broken part paths, inverted thresholds and nose setup problems in the Scene dock.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `PackedStringArray`

```gdscript
print(rig._get_configuration_warnings())
```

## _update_orientation

```gdscript
func _update_orientation() -> void
```

Private. Resolves the orientation and emits `orientation_changed` when it differs.

- **Kind:** method (private)
- **Parameters:** none
- **Returns:** `void`

```gdscript
# internal
```

## _compose

```gdscript
func _compose(part: HeadPart) -> HeadPerspectiveWeight
```

Private. Total pose for a part.

- **Kind:** method (private)
- **Parameters:** `part` (`HeadPart`): the part
- **Returns:** `HeadPerspectiveWeight`

```gdscript
# internal
```

## _node

```gdscript
func _node(part: HeadPart) -> Node2D
```

Private. Resolves a part path; null if the part, path or node is missing.

- **Kind:** method (private)
- **Parameters:** `part` (`HeadPart`): the part
- **Returns:** `Node2D or null`

```gdscript
# internal
```

## _adjustment

```gdscript
func _adjustment(id: StringName) -> Vector2
```

Private. Layout shift for a part id.

- **Kind:** method (private)
- **Parameters:** `id` (`StringName`): part id
- **Returns:** `Vector2`
- **Notes:** Among the scaffold ids, all but `head` have adjustments.

```gdscript
# internal
```

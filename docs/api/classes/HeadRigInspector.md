# HeadRigInspector

[API index](../index.md) · [Module: editors](../modules/editors.md)

- **Source:** `src/editors/head_rig_inspector.gd`
- **Extends:** `EditorInspectorPlugin`
- **Purpose:** The Face Builder panel shown above the Inspector properties of a HeadRig2D. The script has no `class_name`; plugin.gd preloads it.
- **Depends on:** HeadRig2D, XYPads, HeadRigScaffolder, HeadNoseConfig, HeadNoseView

**Members:** [undo](#undo), [LAYOUT_SLIDERS](#layout_sliders), [NOSE_SLOTS](#nose_slots), [_can_handle](#_can_handle), [_parse_begin](#_parse_begin), [_button](#_button), [_slider](#_slider), [_follow](#_follow), [_perspective_pad](#_perspective_pad), [_change_perspective](#_change_perspective), [_nose_slot](#_nose_slot), [_nose_view](#_nose_view), [_pick_nose_node](#_pick_nose_node), [_change_nose](#_change_nose), [_sync_slider](#_sync_slider), [_change](#_change), [_reset_layout](#_reset_layout)

## undo

```gdscript
var undo: EditorUndoRedoManager
```

Set by plugin.gd. Every panel edit goes through it.

- **Kind:** property
- **Type:** `EditorUndoRedoManager`
- **Default:** `null`

```gdscript
inspector.undo = get_undo_redo()
```

## LAYOUT_SLIDERS

```gdscript
const LAYOUT_SLIDERS: Array
```

Rows of [property, label, min, max, step].

- **Kind:** constant
- **Type:** `Array`
- **Default:** `8 rows`

```gdscript
for row in LAYOUT_SLIDERS: print(row[0])
```

## NOSE_SLOTS

```gdscript
const NOSE_SLOTS: Array
```

Rows of [config property, label].

- **Kind:** constant
- **Type:** `Array`
- **Default:** `3 rows`

```gdscript
for row in NOSE_SLOTS: print(row[1])
```

## _can_handle

```gdscript
func _can_handle(object: Object) -> bool
```

True for HeadRig2D.

- **Kind:** method (private)
- **Parameters:** `object` (`Object`): selection
- **Returns:** `bool`

```gdscript
# called by Godot
```

## _parse_begin

```gdscript
func _parse_begin(object: Object) -> void
```

Builds the panel.

- **Kind:** method (private)
- **Parameters:** `object` (`Object`): the rig
- **Returns:** `void`

```gdscript
# called by Godot
```

## _button

```gdscript
func _button(box: Control, title: String, action: Callable) -> void
```

Adds a button.

- **Kind:** method (private)
- **Parameters:** `box` (`Control`): parent; `title` (`String`): text; `action` (`Callable`): on press
- **Returns:** `void`

```gdscript
_button(box, "Run", my_func)
```

## _slider

```gdscript
func _slider(box: Control, rig: HeadRig2D, property: String, title: String, low: float, high: float, step: float) -> void
```

Adds a slider bound to a rig property.

- **Kind:** method (private)
- **Parameters:** `box` (`Control`): parent; `rig` (`HeadRig2D`): rig; `property` (`String`): property; `title` (`String`): label; `low` (`float`): minimum; `high` (`float`): maximum; `step` (`float`): step
- **Returns:** `void`

```gdscript
# internal
```

## _follow

```gdscript
func _follow(control: Control, rig: HeadRig2D, source: Signal, sync: Callable) -> void
```

Keeps a control in step with a signal and undo history, and disconnects when it closes.

- **Kind:** method (private)
- **Parameters:** `control` (`Control`): owner of the connection; `rig` (`HeadRig2D`): rig; `source` (`Signal`): signal; `sync` (`Callable`): a distinct lambda per control
- **Returns:** `void`
- **Notes:** Do not pass `method.bind()` for several controls; Godot rejects the second connection.

```gdscript
# internal
```

## _perspective_pad

```gdscript
func _perspective_pad(box: Control, rig: HeadRig2D) -> void
```

Adds the XY pad, snap box and centre button.

- **Kind:** method (private)
- **Parameters:** `box` (`Control`): parent; `rig` (`HeadRig2D`): rig
- **Returns:** `void`

```gdscript
# internal
```

## _change_perspective

```gdscript
func _change_perspective(rig: HeadRig2D, point: Vector2) -> void
```

Sets both axes as one undo step.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): rig; `point` (`Vector2`): new X/Y
- **Returns:** `void`

```gdscript
# internal
```

## _nose_slot

```gdscript
func _nose_slot(box: Control, rig: HeadRig2D, slot: StringName, title: String) -> void
```

Adds the pickers for one view.

- **Kind:** method (private)
- **Parameters:** `box` (`Control`): parent; `rig` (`HeadRig2D`): edited rig; `slot` (`StringName`): middle, left or right; `title` (`String`): label
- **Returns:** `void`

```gdscript
# internal
```

## _nose_view

```gdscript
func _nose_view(rig: HeadRig2D, slot: StringName) -> HeadNoseView
```

The stored view or null.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): edited rig; `slot` (`StringName`): middle, left or right
- **Returns:** `HeadNoseView or null`

```gdscript
# internal
```

## _pick_nose_node

```gdscript
func _pick_nose_node(rig: HeadRig2D, slot: StringName, path: NodePath) -> void
```

Converts a scene-root path to a rig path and stores it.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): edited rig; `slot` (`StringName`): middle, left or right; `path` (`NodePath`): from the node selector
- **Returns:** `void`

```gdscript
# internal
```

## _change_nose

```gdscript
func _change_nose(rig: HeadRig2D, slot: StringName, values: Dictionary) -> void
```

Writes view properties as one undo step, creating resources when needed.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): edited rig; `slot` (`StringName`): middle, left or right; `values` (`Dictionary`): property name to value
- **Returns:** `void`

```gdscript
# internal
```

## _sync_slider

```gdscript
func _sync_slider(rig: HeadRig2D, property: String, slider: EditorSpinSlider) -> void
```

Updates a slider without emitting.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): rig; `property` (`String`): property; `slider` (`EditorSpinSlider`): slider
- **Returns:** `void`

```gdscript
# internal
```

## _change

```gdscript
func _change(rig: HeadRig2D, property: String, value: Variant) -> void
```

Undoable property change.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): rig; `property` (`String`): property; `value` (`Variant`): new value
- **Returns:** `void`

```gdscript
# internal
```

## _reset_layout

```gdscript
func _reset_layout(rig: HeadRig2D) -> void
```

Returns all eight adjustments to 0 in one undo step.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): rig
- **Returns:** `void`

```gdscript
# internal
```

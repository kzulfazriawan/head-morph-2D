
@tool
extends EditorInspectorPlugin

## Godot's undo history, handed over by plugin.gd so Ctrl+Z works.
var undo: EditorUndoRedoManager

## property, label, minimum, maximum, step
const LAYOUT_SLIDERS: Array = [
	['adjustment_eye_spacing' , 'Eyes X (spacing)', -150.0, 150.0, 1.0],
	['adjustment_eye_height'  , 'Eyes Y', -150.0, 150.0, 1.0],
	['adjustment_brow_spacing', 'Brows X (spacing)', -150.0, 150.0, 1.0],
	['adjustment_brow_height' , 'Brows Y', -150.0, 150.0, 1.0],
	['adjustment_ear_spacing' , 'Ears X (spacing)', -150.0, 150.0, 1.0],
	['adjustment_ear_height'  , 'Ears Y', -150.0, 150.0, 1.0],
	['adjustment_nose_height' , 'Nose Y', -150.0, 150.0, 1.0],
	['adjustment_mouth_height', 'Mouth Y', -150.0, 150.0, 1.0],
]

## property on HeadNoseConfig, label
const NOSE_SLOTS: Array = [
	[&'middle', 'Nose Middle'],
	[&'left', 'Nose Left'],
	[&'right', 'Nose Right'],
]

## Godot asks this for every selected object. Returning true shows our panel.
func _can_handle(object: Object) -> bool:
	return object is HeadRig2D

func _parse_begin(object: Object) -> void:
	var rig: HeadRig2D = object
	var box := VBoxContainer.new()
	
	_button(box, 'Create hierarchy', func() -> void:
		var root: Node = rig.owner if rig.owner != null else rig
		HeadRigScaffolder.construct(rig, root)
		rig.notify_property_list_changed()
		EditorInterface.mark_scene_as_unsaved())

	_perspective_pad(box, rig)

	for row: Array in LAYOUT_SLIDERS:
		_slider(box, rig, row[0], row[1], row[2], row[3], row[4])
	_button(box, 'Reset face layout', func() -> void: _reset_layout(rig))

	for row: Array in NOSE_SLOTS:
		_nose_slot(box, rig, row[0], row[1])
	# Without this line Godot never shows the controls built above.
	add_custom_control(box)

## Private helper. Creates a button that runs `action` when pressed.
## Saves repeating these lines for every button.
func _button(box: Control, title: String, action: Callable) -> void:
	var button := Button.new()
	button.text = title
	button.pressed.connect(action)
	box.add_child(button)

## Private helper. A labelled slider bound to one rig property.
func _slider(
	box: Control,
	rig: HeadRig2D,
	property: String,
	title: String,
	low: float,
	high: float,
	step: float
) -> void:
	var slider := EditorSpinSlider.new()
	slider.label     = title
	slider.min_value = low
	slider.max_value = high
	slider.step      = step
	slider.value     = rig.get(property)
	slider.value_changed.connect(func(v: float) -> void: _change(rig, property, v))
	box.add_child(slider)
	# Keeps the slider correct after external changes, Ctrl+Z or Reset.
	# A lambda per slider: Godot refuses to connect one method twice to a signal,
	# even with different bound arguments.
	_follow(slider, rig, rig.layout_changed, func() -> void: _sync_slider(rig, property, slider))

## Private helper. Runs `sync` on `source`, after every editor action and after
## undo/redo, until `control` closes.
func _follow(control: Control, rig: HeadRig2D, source: Signal, sync: Callable) -> void:
	source.connect(sync)
	if undo != null:
		# history_changed covers new actions; version_changed covers undo and redo.
		undo.history_changed.connect(sync)
		undo.version_changed.connect(sync)
	control.tree_exiting.connect(func() -> void:
		if is_instance_valid(rig) and source.is_connected(sync):
			source.disconnect(sync)
		if undo != null and undo.version_changed.is_connected(sync):
			undo.history_changed.disconnect(sync)
			undo.version_changed.disconnect(sync)
	)

## Private helper. The draggable Perspective X/Y pad.
func _perspective_pad(box: Control, rig: HeadRig2D) -> void:
	var title := Label.new()
	title.text = 'Perspective X / Y'
	box.add_child(title)
	var pad := XYPads.new()
	pad.value = Vector2(rig.perspective_x, rig.perspective_y)
	pad.picked.connect(func(point: Vector2) -> void: _change_perspective(rig, point))
	box.add_child(pad)
	var snap := CheckBox.new()
	snap.text = 'Snap to 0.25'
	snap.toggled.connect(func(on: bool) -> void: pad.snap = on)
	box.add_child(snap)
	_button(box, 'Centre perspective', func() -> void: _change_perspective(rig, Vector2.ZERO))
	_follow(pad, rig, rig.perspective_changed, func() -> void:
		if is_instance_valid(rig) and is_instance_valid(pad):
			pad.value = Vector2(rig.perspective_x, rig.perspective_y)
			pad.queue_redraw())

## Private helper. Sets both axes as one undo step.
func _change_perspective(rig: HeadRig2D, point: Vector2) -> void:
	undo.create_action('Set perspective', UndoRedo.MERGE_ENDS)
	undo.add_do_property(rig, 'perspective_x', point.x)
	undo.add_do_property(rig, 'perspective_y', point.y)
	undo.add_undo_property(rig, 'perspective_x', rig.perspective_x)
	undo.add_undo_property(rig, 'perspective_y', rig.perspective_y)
	undo.commit_action()

## Private helper. Texture and node pickers for one nose view.
func _nose_slot(box: Control, rig: HeadRig2D, slot: StringName, title: String) -> void:
	var group := VBoxContainer.new()
	box.add_child(group)
	var label := Label.new()
	label.text = title
	group.add_child(label)

	var picker := EditorResourcePicker.new()
	picker.base_type = 'Texture2D'
	picker.resource_changed.connect(func(texture: Resource) -> void:
		_change_nose(rig, slot, {&'texture': texture}))
	group.add_child(picker)

	var row := HBoxContainer.new()
	group.add_child(row)
	var choose := Button.new()
	choose.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	choose.clip_text = true
	choose.pressed.connect(func() -> void:
		EditorInterface.popup_node_selector(
			func(path: NodePath) -> void: _pick_nose_node(rig, slot, path),
			[&'Node2D']
		))
	row.add_child(choose)
	_button(row, 'Clear', func() -> void:
		_change_nose(rig, slot, {&'texture': null, &'node_path': NodePath()}))

	var sync := func() -> void:
		if not (is_instance_valid(rig) and is_instance_valid(picker)):
			return
		var view: HeadNoseView = _nose_view(rig, slot)
		picker.edited_resource = view.texture if view != null else null
		var has_node: bool = view != null and not view.node_path.is_empty()
		choose.text = 'Node: %s' % view.node_path if has_node else 'Choose node...'
	sync.call()
	_follow(group, rig, rig.property_list_changed, sync)

## Private helper. The stored view for one slot, or null.
func _nose_view(rig: HeadRig2D, slot: StringName) -> HeadNoseView:
	return rig.nose_config.get(slot) if rig.nose_config != null else null

## Private helper. `path` is relative to the scene root; views store it relative to the rig.
func _pick_nose_node(rig: HeadRig2D, slot: StringName, path: NodePath) -> void:
	if path.is_empty() or not is_instance_valid(rig):
		return
	var node: Node = EditorInterface.get_edited_scene_root().get_node_or_null(path)
	if node is Node2D:
		_change_nose(rig, slot, {&'node_path': rig.get_path_to(node)})

## Private helper. Writes view properties as one undo step, creating the
## config and view resources the first time they are needed.
func _change_nose(rig: HeadRig2D, slot: StringName, values: Dictionary) -> void:
	var view: HeadNoseView = _nose_view(rig, slot)
	var clearing: bool = values.values().all(func(v: Variant) -> bool:
		return v == null or (v is NodePath and v.is_empty()))
	if view == null and clearing:
		return
	undo.create_action('Set nose ' + slot, UndoRedo.MERGE_DISABLE, rig)
	if view != null:
		for key: StringName in values:
			undo.add_do_property(view, key, values[key])
			undo.add_undo_property(view, key, view.get(key))
	else:
		var created := HeadNoseView.new()
		for key: StringName in values:
			created.set(key, values[key])
		if rig.nose_config == null:
			var config := HeadNoseConfig.new()
			config.set(slot, created)
			undo.add_do_property(rig, 'nose_config', config)
			undo.add_undo_property(rig, 'nose_config', null)
			undo.add_do_reference(config)
		else:
			undo.add_do_property(rig.nose_config, slot, created)
			undo.add_undo_property(rig.nose_config, slot, null)
			undo.add_do_reference(created)
	undo.commit_action()

## Private helper. Synchronizes the slider without triggering another change.
func _sync_slider(rig: HeadRig2D, property: String, slider: EditorSpinSlider) -> void:
	if is_instance_valid(rig) and is_instance_valid(slider):
		slider.set_value_no_signal(rig.get(property))

## Private helper. Changes a rig property in a way Ctrl+Z can undo.
func _change(rig: HeadRig2D, property: String, value: Variant) -> void:
	undo.create_action('Set ' + property, UndoRedo.MERGE_ENDS)
	undo.add_do_property(rig, property, value)
	undo.add_undo_property(rig, property, rig.get(property))
	undo.commit_action()

## Private helper. Returns every layout value to its default as one undo step.
func _reset_layout(rig: HeadRig2D) -> void:
	undo.create_action('Reset face layout')
	for row: Array in LAYOUT_SLIDERS:
		var property: String = row[0]
		undo.add_do_property(rig, property, 0.0)
		undo.add_undo_property(rig, property, rig.get(property))
	undo.commit_action()

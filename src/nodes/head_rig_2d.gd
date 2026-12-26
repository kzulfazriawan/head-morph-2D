
@tool
extends Node2D
class_name HeadRig2D

signal layout_changed
## Sent when perspective_x or perspective_y is set to a new value.
signal perspective_changed
## Sent when the face moves between front and a three-quarter side.
signal orientation_changed(orientation: HeadPerspectiveController.FaceOrientation)

## One entry per head part. This is the list the rig loops over.
@export var parts: Array[HeadPart] = []:
	set(value):
		parts = value
		update_configuration_warnings()
## Turn off before moving parts by hand.
@export var preview: bool = true:
	set(value):
		if not value:
			reset()
			_rest.clear()
		preview = value
@export_group('Controller', 'controller_')
## How fast the face follows X/Y. Higher is snappier; 0 is instant.
@export var controller_speed: float = 10.0
@export_subgroup('Perspective', 'perspective_')
## Target left/right view: -1 left, 0 front, 1 right.
@export_range(-1.0, 1.0, 0.01) var perspective_x: float = 0.0:
	set(value):
		if perspective_x == value or not is_finite(value):
			return
		perspective_x = value
		perspective_changed.emit()
## Target down/up view: -1 down, 0 front, 1 up.
@export_range(-1.0, 1.0, 0.01) var perspective_y: float = 0.0:
	set(value):
		if perspective_y == value or not is_finite(value):
			return
		perspective_y = value
		perspective_changed.emit()
@export_subgroup('Adjustment', 'adjustment_')
## Pixels each ear moves outward. Negative brings the ears together.
@export_range(-150.0, 150.0, 1.0) var adjustment_ear_spacing: float = 0.0:
	set(value):
		if adjustment_ear_spacing == value:
			return
		adjustment_ear_spacing = value
		layout_changed.emit()
## Vertical ear shift in pixels. Positive is down.
@export_range(-150.0, 150.0, 1.0) var adjustment_ear_height: float = 0.0:
	set(value):
		if adjustment_ear_height == value:
			return
		adjustment_ear_height = value
		layout_changed.emit()
## Pixels each eye moves outward. Negative brings the eyes together.
@export_range(-150.0, 150.0, 1.0) var adjustment_eye_spacing: float = 0.0:
	set(value):
		if adjustment_eye_spacing == value:
			return
		adjustment_eye_spacing = value
		layout_changed.emit()
## Vertical eye shift in pixels. Positive is down.
@export_range(-150.0, 150.0, 1.0) var adjustment_eye_height: float = 0.0:
	set(value):
		if adjustment_eye_height == value:
			return
		adjustment_eye_height = value
		layout_changed.emit()
## Pixels each eyebrow moves outward.
@export_range(-150.0, 150.0, 1.0) var adjustment_brow_spacing: float = 0.0:
	set(value):
		if adjustment_brow_spacing == value:
			return
		adjustment_brow_spacing = value
		layout_changed.emit()
## Vertical eyebrow shift in pixels. Positive is down.
@export_range(-150.0, 150.0, 1.0) var adjustment_brow_height: float = 0.0:
	set(value):
		if adjustment_brow_height == value:
			return
		adjustment_brow_height = value
		layout_changed.emit()
## Vertical nose shift in pixels. Positive is down.
@export_range(-150.0, 150.0, 1.0) var adjustment_nose_height: float = 0.0:
	set(value):
		if adjustment_nose_height == value:
			return
		adjustment_nose_height = value
		layout_changed.emit()
## Vertical mouth shift in pixels. Positive is down.
@export_range(-150.0, 150.0, 1.0) var adjustment_mouth_height: float = 0.0:
	set(value):
		if adjustment_mouth_height == value:
			return
		adjustment_mouth_height = value
		layout_changed.emit()

@export_group('Orientation', 'orientation_')
## The face turns three-quarter when |X| reaches this.
@export_range(0.01, 1.0, 0.01) var orientation_enter_threshold: float = 0.5:
	set(value):
		orientation_enter_threshold = value
		update_configuration_warnings()
## The face returns to front when |X| drops below this. Keep it under the enter value.
@export_range(0.0, 1.0, 0.01) var orientation_exit_threshold: float = 0.4:
	set(value):
		orientation_exit_threshold = value
		update_configuration_warnings()

@export_group('Nose', 'nose_')
## The middle, left and right nose views. Empty keeps the nose as you built it.
@export var nose_config: HeadNoseConfig:
	set(value):
		if nose_config != null and nose_config.changed.is_connected(update_configuration_warnings):
			nose_config.changed.disconnect(update_configuration_warnings)
		nose_config = value
		if nose_config != null:
			nose_config.changed.connect(update_configuration_warnings)
		update_configuration_warnings()

## Does the X/Y smoothing and maths.
var _perspective := HeadPerspectiveController.new()
## Each node's original position, rotation and scale, saved before we first move it.
var _rest := {}
## Shows the nose view that matches the orientation.
var _nose := HeadNoseSwitcher.new()
var _orientation: HeadPerspectiveController.FaceOrientation = HeadPerspectiveController.FaceOrientation.FRONT


## Starts on the saved pose instead of easing in from the front.
func _ready() -> void:
	_perspective.current = Vector2(perspective_x, perspective_y)
	_update_orientation()

## Keeps the posed face out of the saved scene. Without this the pose is stored
## as the rest pose and gets added a second time when the scene is reopened.
func _notification(what: int) -> void:
	if what == NOTIFICATION_EDITOR_PRE_SAVE:
		reset()
	elif what == NOTIFICATION_EDITOR_POST_SAVE:
		apply()

## The orientation currently shown.
func get_orientation() -> HeadPerspectiveController.FaceOrientation:
	return _orientation

## The smoothed X/Y currently shown.
func get_current_perspective() -> Vector2:
	return _perspective.current

## Lists setup problems next to the node in the Scene dock.
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	for part: HeadPart in parts:
		if part != null and not part.node_path.is_empty() and _node(part) == null:
			warnings.append("Part '%s': no Node2D at '%s'." % [part.id, part.node_path])
	if orientation_exit_threshold > orientation_enter_threshold:
		warnings.append('Orientation exit threshold is above the enter threshold; the enter value is used.')
	var nose_node: Node2D = null
	for part: HeadPart in parts:
		if part != null and part.id == &'nose':
			nose_node = _node(part)
	warnings.append_array(HeadNoseSwitcher.get_warnings(self, nose_config, nose_node))
	return warnings


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_perspective.step(
		Vector2(perspective_x, perspective_y), delta, controller_speed
	)
	_update_orientation()
	apply()

## Apply the face pose when preview is on.
## For each part: find the node -> remember where it's started -> then write the rest + pose.
func apply() -> void:
	if preview:
		var active_nodes: Array[Node2D] = []
		for part: HeadPart in parts:
			var node: Node2D = _node(part)
			if node != null:
				active_nodes.append(node)
				if not _rest.has(node):
					_rest[node] = {'p': node.position, 'r': node.rotation, 's': node.scale}
				var rest: Dictionary = _rest[node]
				var pose: HeadPerspectiveWeight = _compose(part)
				node.position = rest['p'] + pose.position + _adjustment(part.id)
				node.rotation = rest['r'] + deg_to_rad(pose.rotation_degrees)
				node.scale    = rest['s'] * pose.scale

		for node: Variant in _rest.keys():
			if not is_instance_valid(node):
				_rest.erase(node)
			elif not node in active_nodes:
				node.position = _rest[node]['p']
				node.rotation = _rest[node]['r']
				node.scale    = _rest[node]['s']
				_rest.erase(node)

		_nose.apply(self, nose_config, _orientation)

## Reset every part back where you place it.
## Note: Used before saving and when preview is turn off
func reset() -> void:
	_nose.restore()
	for node: Variant in _rest:
		if is_instance_valid(node):
			node.position = _rest[node]['p']
			node.rotation = _rest[node]['r']
			node.scale    = _rest[node]['s']

## Private helper. Updates the orientation from the smoothed X and reports changes.
func _update_orientation() -> void:
	var next := HeadPerspectiveController.resolve_orientation(
		_perspective.current.x,
		_orientation,
		orientation_enter_threshold,
		orientation_exit_threshold
	)
	if next != _orientation:
		_orientation = next
		orientation_changed.emit(next)

## Private helper. Adds up every layer for one part and returns the total pose.
func _compose(part: HeadPart) -> HeadPerspectiveWeight:
	var pose := _perspective.eval(part)
	return pose

## Private helper. Turns a part's path into the actual node.
## Returns null if the path is empty or wrong, so a missing part is skipped instead of crashing.
func _node(part: HeadPart) -> Node2D:
	if part != null and is_instance_valid(part) and not part.node_path.is_empty():
		return get_node_or_null(part.node_path) as Node2D
	return null

## Private helper. Your layout shift for one part. Left and right mirror each other on X.
func _adjustment(id: StringName) -> Vector2:
	match id:
		&'left_eye':
			return Vector2(-adjustment_eye_spacing, adjustment_eye_height)
		&'right_eye':
			return Vector2(adjustment_eye_spacing, adjustment_eye_height)
		&'left_eyebrow':
			return Vector2(-adjustment_brow_spacing, adjustment_brow_height)
		&'right_eyebrow':
			return Vector2(adjustment_brow_spacing, adjustment_brow_height)
		&'left_ear':
			return Vector2(-adjustment_ear_spacing, adjustment_ear_height)
		&'right_ear':
			return Vector2(adjustment_ear_spacing, adjustment_ear_height)
		&'nose':
			return Vector2(0.0, adjustment_nose_height)
		&'mouth':
			return Vector2(0.0, adjustment_mouth_height)
	return Vector2.ZERO

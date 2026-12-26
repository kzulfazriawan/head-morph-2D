@tool
extends Resource
class_name HeadNoseConfig
## The three nose views of one character.

## Path from the rig to the visual used by views that name no node.
@export_node_path('Node2D') var default_visual_path: NodePath = ^'Nose/Visual':
	set(value):
		default_visual_path = value
		emit_changed()
## Shown when the face is to the front, and whenever a side view is unusable.
@export var middle: HeadNoseView:
	set(value):
		_unwatch(middle)
		middle = value
		_watch(middle)
## Shown at three-quarter left.
@export var left: HeadNoseView:
	set(value):
		_unwatch(left)
		left = value
		_watch(left)
## Shown at three-quarter right.
@export var right: HeadNoseView:
	set(value):
		_unwatch(right)
		right = value
		_watch(right)

## The view stored for an orientation. May be null.
func view_for(orientation: HeadPerspectiveController.FaceOrientation) -> HeadNoseView:
	match orientation:
		HeadPerspectiveController.FaceOrientation.THREE_QUARTER_LEFT:
			return left
		HeadPerspectiveController.FaceOrientation.THREE_QUARTER_RIGHT:
			return right
	return middle

## Private helper. Passes a view's changes on as changes of the config.
## Reference counted because two slots may share one view.
func _watch(view: HeadNoseView) -> void:
	if view != null:
		view.changed.connect(emit_changed, CONNECT_REFERENCE_COUNTED)
	emit_changed()

## Private helper.
func _unwatch(view: HeadNoseView) -> void:
	if view != null and view.changed.is_connected(emit_changed):
		view.changed.disconnect(emit_changed)

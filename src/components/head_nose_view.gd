@tool
extends Resource
class_name HeadNoseView
## One nose look: a node to show, a texture to use, or both.

## Path from the rig to a Sprite2D, Polygon2D or other Node2D shown for this view.
## Leave empty to use the config's default visual.
@export_node_path('Node2D') var node_path: NodePath:
	set(value):
		node_path = value
		emit_changed()
## Optional texture put on that Sprite2D or Polygon2D while this view is active.
@export var texture: Texture2D:
	set(value):
		texture = value
		emit_changed()

## True when the view has something of its own to show.
func is_assigned() -> bool:
	return not node_path.is_empty() or texture != null

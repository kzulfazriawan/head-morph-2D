@tool
extends RefCounted
class_name HeadNoseSwitcher
## Shows one nose view and remembers how the nodes looked before, so it can undo that.

## Node -> visibility before the switcher first touched it.
var _visibility := {}
## Node -> texture it had before a view texture replaced it.
var _textures := {}
## Missing paths already reported, so the output is not flooded every frame.
var _warned := {}

## Shows the view for `orientation`. Writes only the values that differ.
func apply(
	rig: Node,
	config: HeadNoseConfig,
	orientation: HeadPerspectiveController.FaceOrientation
) -> void:
	if config == null:
		restore()
		return
	var fallback: Node2D = _find(rig, config.default_visual_path)
	var view: HeadNoseView = config.view_for(orientation)
	var target: Node2D = null
	if view != null and view.is_assigned():
		target = _target(rig, view, fallback)
	if target == null:
		view = config.middle
		target = _target(rig, view, fallback)
		if target == null:
			target = fallback
	# Nothing valid to show: leave the nose as built rather than hiding it.
	if target == null:
		restore()
		return

	var managed: Array[Node2D] = []
	for node: Node2D in [
		fallback,
		_target(rig, config.middle, fallback),
		_target(rig, config.left, fallback),
		_target(rig, config.right, fallback),
	]:
		if node != null and not node in managed:
			managed.append(node)

	for node: Node2D in managed:
		if not _visibility.has(node):
			_visibility[node] = node.visible
		var shown: bool = node == target or node.is_ancestor_of(target)
		if node.visible != shown:
			node.visible = shown
		if node == target and view != null and view.texture != null and _has_texture(node):
			if not _textures.has(node):
				_textures[node] = node.get('texture')
			if node.get('texture') != view.texture:
				node.set('texture', view.texture)
		else:
			_restore_texture(node)

	for node: Variant in _visibility.keys():
		if not is_instance_valid(node) or not node in managed:
			_release(node)

## Puts visibility and textures back as they were.
func restore() -> void:
	for node: Variant in _visibility.keys():
		_release(node)

## Setup problems, for the rig's configuration warnings.
static func get_warnings(rig: Node, config: HeadNoseConfig, nose_node: Node2D) -> PackedStringArray:
	var warnings := PackedStringArray()
	if config == null:
		return warnings
	var fallback := rig.get_node_or_null(config.default_visual_path) as Node2D
	for row: Array in [['Middle', config.middle], ['Left', config.left], ['Right', config.right]]:
		var title: String = row[0]
		var view: HeadNoseView = row[1]
		if view == null or not view.is_assigned():
			if title != 'Middle':
				warnings.append('Nose %s is not assigned; Nose Middle is shown instead.' % title)
			elif fallback == null:
				warnings.append("Nose Middle: no Node2D at default path '%s'." % config.default_visual_path)
			continue
		var node: Node2D = fallback
		if not view.node_path.is_empty():
			node = rig.get_node_or_null(view.node_path) as Node2D
		if node == null:
			warnings.append('Nose %s: its node was not found.' % title)
			continue
		if view.texture != null and not _has_texture(node):
			warnings.append('Nose %s: a texture needs a Sprite2D or Polygon2D.' % title)
		if nose_node != null and node != nose_node and not nose_node.is_ancestor_of(node):
			warnings.append('Nose %s is outside the nose part, so it will not follow the head.' % title)
		if fallback != null and node != fallback and fallback.is_ancestor_of(node):
			warnings.append('Nose %s is a child of the default visual; make it a sibling.' % title)
	return warnings

## Private helper. The node a view draws on, or null when its path is broken.
func _target(rig: Node, view: HeadNoseView, fallback: Node2D) -> Node2D:
	if view == null or view.node_path.is_empty():
		return fallback
	var node: Node2D = _find(rig, view.node_path)
	if node == null and not _warned.has(view.node_path):
		_warned[view.node_path] = true
		push_warning("HeadRig2D: no nose Node2D at '%s'." % view.node_path)
	return node

## Private helper.
func _find(rig: Node, path: NodePath) -> Node2D:
	return null if path.is_empty() else rig.get_node_or_null(path) as Node2D

## Private helper.
static func _has_texture(node: Node2D) -> bool:
	return node is Sprite2D or node is Polygon2D

## Private helper.
func _restore_texture(node: Node2D) -> void:
	if _textures.has(node):
		node.set('texture', _textures[node])
		_textures.erase(node)

## Private helper. Restores one node and forgets it. The node may already be freed.
func _release(node: Variant) -> void:
	if is_instance_valid(node):
		_restore_texture(node)
		node.visible = _visibility[node]
	_textures.erase(node)
	_visibility.erase(node)

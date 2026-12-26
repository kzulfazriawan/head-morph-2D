@tool
extends RefCounted
class_name HeadRigScaffolder
## Creates the nine parts and gives them starting poses.

## id, path, position, shift at X edge, shift at Y edge
const SCAFFOLD: Array = [
	[&'head', 'Head', Vector2.ZERO, 10, 7],
	[&'left_eye', 'Eyes/LeftEye', Vector2(-25, 0), 15, 10],
	[&'right_eye', 'Eyes/RightEye', Vector2(25, 0), 15, 10],
	[&'left_eyebrow', 'Eyebrows/LeftEyebrow', Vector2(-25, -18), 15, 10],
	[&'right_eyebrow', 'Eyebrows/RightEyebrow', Vector2(25, -18), 15, 10],
	[&'left_ear', 'Ear/LeftEar', Vector2(-49, 5), 10, 5],
	[&'right_ear', 'Ear/RightEar', Vector2(49, 5), 10, 5],
	[&'nose', 'Nose', Vector2(0, 22), 15, 8],
	[&'mouth', 'Mouth', Vector2(0, 47), 12, 8],
]

## Creates missing nodes and components. Pass the edited scene root as owner.
## Safe to run again: parts and nodes you already have are kept as they are.
static func construct(rig: HeadRig2D, owner: Node) -> void:
	var list: Array[HeadPart] = rig.parts.duplicate()
	for row: Array in SCAFFOLD:
		var existing: HeadPart = _find_part(list, row[0])
		if existing != null and rig.get_node_or_null(existing.node_path) != null:
			continue
		_build_path(rig, owner, String(row[1]), row[2])
		if existing != null:
			continue
		var part := HeadPart.new()
		part.id = row[0]
		part.node_path    = NodePath(String(row[1]))
		part.offset_left  = HeadPerspectiveWeight.start(Vector2(-row[3], 0))
		part.offset_right = HeadPerspectiveWeight.start(Vector2(row[3], 0))
		part.offset_up    = HeadPerspectiveWeight.start(Vector2(0, -row[4]))
		part.offset_down  = HeadPerspectiveWeight.start(Vector2(0, row[4]))
		list.append(part)
	rig.parts = list
	rig.update_configuration_warnings()

## Private helper. The part with this id, or null.
static func _find_part(list: Array[HeadPart], id: StringName) -> HeadPart:
	for part: HeadPart in list:
		if part != null and part.id == id:
			return part
	return null

## Private helper. Makes each missing node along `path`. The last one is the part
## itself, which also gets its starting position and an empty Visual sprite.
static func _build_path(rig: HeadRig2D, owner: Node, path: String, position: Vector2) -> void:
	var titles: PackedStringArray = path.split('/')
	var parent: Node = rig
	for index: int in titles.size():
		var title: String = titles[index]
		var leaf: bool = index == titles.size() - 1
		var child: Node = parent.get_node_or_null(title)
		# Version 1.0 left eyes and eyebrows directly under the rig. Move them home.
		if child == null and parent != rig:
			child = rig.get_node_or_null(title)
			if child is Node2D:
				_move_under(child, parent)
				if child.get_child_count() == 0 and child.position.is_equal_approx(-parent.position):
					_dress(child, owner, position)
		if child == null:
			child = Node2D.new()
			child.name = title
			parent.add_child(child)
			child.owner = owner
			if leaf:
				_dress(child, owner, position)
		parent = child

## Private helper. Reparents a node, keeping its place on screen and the owners
## that decide what gets saved. Node.reparent() warns about owners here.
static func _move_under(node: Node2D, parent: Node2D) -> void:
	var owners := {}
	for item: Node in [node] + node.find_children('*', '', true, false):
		owners[item] = item.owner
		item.owner = null
	var placed: Transform2D = parent.transform.affine_inverse() * node.transform
	node.get_parent().remove_child(node)
	parent.add_child(node)
	node.transform = placed
	for item: Node in owners:
		item.owner = owners[item]

## Private helper. Gives a new part node its position and Visual sprite.
static func _dress(node: Node2D, owner: Node, position: Vector2) -> void:
	node.position = position
	var sprite := Sprite2D.new()
	sprite.name = 'Visual'
	node.add_child(sprite)
	sprite.owner = owner

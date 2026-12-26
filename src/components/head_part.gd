@tool
extends Resource
class_name HeadPart
## The head parts/component part such as eyes, eyebrows, nose, mouth or face.

## Name of the part.
@export var id: StringName
## Path from the rig to a Node2D.
@export var node_path: NodePath
## Change when X is -1.
@export var offset_left: HeadPerspectiveWeight
## Change when X is 1.
@export var offset_right: HeadPerspectiveWeight
## Change when Y is 1.
@export var offset_up: HeadPerspectiveWeight
## Change when Y is -1.
@export var offset_down: HeadPerspectiveWeight

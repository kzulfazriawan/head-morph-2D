@tool
extends Resource
class_name HeadPerspectiveWeight

## How far to move from rest, in pixels. Y is negative going up.
@export var position: Vector2 = Vector2.ZERO
## Extra turn in degrees. Positive is clockwise.
@export var rotation_degrees: float = 0.0
## Size multiplier. (1, 1) means unchanged; (0.5, 1) is half as wide.
@export var scale: Vector2 = Vector2.ONE

## Creates or Rest a new transform in one line.
static func start(
	new_position: Vector2,
	new_rotation:= 0.0,
	new_scale:= Vector2.ONE
) -> HeadPerspectiveWeight:
	var res = HeadPerspectiveWeight.new()
	res.position         = new_position
	res.rotation_degrees = new_rotation
	res.scale            = new_scale
	return res

## Adds or Stacks another pos on top of the current transorm at weight from 0 to 1.
func add(res: HeadPerspectiveWeight, weight: float = 1.0) -> void:
	if is_instance_valid(res) and res != null:
		position += res.position * weight
		rotation_degrees += res.rotation_degrees * weight
		scale *= Vector2.ONE.lerp(res.scale, weight) # multiply the scale in interpolate

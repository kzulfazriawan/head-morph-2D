@tool
extends RefCounted
class_name HeadPerspectiveController
## Turns an X/Y value into a pose.

## Which side of the face is toward the viewer. Left and right are screen directions.
enum FaceOrientation { FRONT, THREE_QUARTER_LEFT, THREE_QUARTER_RIGHT }

## Closer than this to the target counts as arrived, so thresholds can be reached.
const SETTLE_DISTANCE: float = 0.0005
## Tolerance for comparing 32-bit vector values with thresholds.
const THRESHOLD_MARGIN: float = 0.0001

## The smoothed X/Y actually shown. It chases the values set on the rig.
var current: Vector2 = Vector2.ZERO

## Frame-rate independent smoothing. Speed 0 snaps.
## Moves `current` a bit closer to `target`, the X/Y you asked for.
## Called every frame. delta is the time since the last frame.
func step(target: Vector2, delta: float, speed: float) -> void:
	if speed <= 0.0:
		current = target
		return
	current = current.lerp(target, 1.0 - exp(-speed * delta))
	if current.distance_to(target) < SETTLE_DISTANCE:
		current = target

## Picks the orientation for a horizontal value, with hysteresis.
## A side is entered at `enter` and left only when x comes back inside `exit`.
## `previous` is the orientation picked last time.
static func resolve_orientation(
	x: float,
	previous: FaceOrientation,
	enter: float,
	exit: float
) -> FaceOrientation:
	enter = maxf(enter, 0.01)
	exit = clampf(exit, 0.0, enter)
	if x <= -enter + THRESHOLD_MARGIN:
		return FaceOrientation.THREE_QUARTER_LEFT
	if x >= enter - THRESHOLD_MARGIN:
		return FaceOrientation.THREE_QUARTER_RIGHT
	if previous == FaceOrientation.THREE_QUARTER_LEFT and x < 0.0 and x <= -exit + THRESHOLD_MARGIN:
		return previous
	if previous == FaceOrientation.THREE_QUARTER_RIGHT and x > 0.0 and x >= exit - THRESHOLD_MARGIN:
		return previous
	return FaceOrientation.FRONT

## Works out how one part should change for the current X/Y.
## Picks the left or right pose, then the up or down pose, and mixes each by how far the axis is.
## Returns a new pose; it moves nothing.
func eval(res: HeadPart) -> HeadPerspectiveWeight:
	var pose = HeadPerspectiveWeight.new()
	pose.add(res.offset_left if current.x < 0.0 else res.offset_right, absf(current.x))
	pose.add(res.offset_down if current.y < 0.0 else res.offset_up, absf(current.y))
	return pose

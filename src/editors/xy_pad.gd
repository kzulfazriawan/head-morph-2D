@tool
extends Control
class_name XYPads

## Sent when the pointer picks a point. Both axes are -1 to 1, up is +Y.
signal picked(point: Vector2)

## Point where the ring is drawn.
@export var value: Vector2 = Vector2.ZERO
## When true, the point locks to the grid.
@export var snap: bool = false
## Grid spacing used by snap.
@export var snap_step: float = 0.25


## Runs on creation. Gives the pad a size and a crosshair cursor.
func _init() -> void:
	custom_minimum_size = Vector2(160, 170)
	mouse_default_cursor_shape = Control.CURSOR_CROSS

## Godot calls this for mouse input. Handles both clicking and dragging.
func _gui_input(event: InputEvent) -> void:
	var click: bool = event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed
	var drag: bool = event is InputEventMouseMotion and event.button_mask & MOUSE_BUTTON_MASK_LEFT
	if not (click or drag):
		return
	# Turn pixels into -1..1, with the centre at zero and Y pointing up.
	var point: Vector2 = (event.position - size / 2.0) / (size / 2.0)
	point.y = -point.y
	if snap:
		point = point.snapped(Vector2(snap_step, snap_step))
	value = point.clamp(-Vector2.ONE, Vector2.ONE)
	picked.emit(value)
	queue_redraw()
	accept_event()

## Godot calls this to paint the pad: two axes, their letters and the ring.
func _draw() -> void:
	var centre: Vector2 = size / 2.0
	draw_line(Vector2(0, centre.y), Vector2(size.x, centre.y), Color.WHITE, 3.0)
	draw_line(Vector2(centre.x, 0), Vector2(centre.x, size.y), Color.WHITE, 3.0)
	var font: Font = get_theme_default_font()
	draw_string(font, Vector2(size.x - 14, centre.y - 8), 'X')
	draw_string(font, Vector2(centre.x + 8, size.y - 4), 'Y')
	var at: Vector2 = centre + Vector2(value.x, -value.y) * centre
	draw_arc(at, 6.0, 0.0, TAU, 24, Color.DEEP_SKY_BLUE, 3.0)

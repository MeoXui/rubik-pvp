extends TextureRect


@export var pass_event := true
@export var draggable := false


var view
var is_mouse_holding := false
var old_pos: Vector2


func _ready() -> void:
	view = get_node("../" + str((texture as ViewportTexture).viewport_path))


func _process(delta: float) -> void:
	pivot_offset.x = clampf(pivot_offset.x, 0.0, 720.0)
	pivot_offset.y = clampf(pivot_offset.y, 0.0, 720.0)


func _gui_input(event: InputEvent) -> void:
	if not view or not texture:
		return
	if event is InputEventMouse:
		if pass_event: _pass_mouse_event_to_view(event)
	if draggable: _dragged_by_mouse(event)


func _pass_mouse_event_to_view(event: InputEventMouse):
	var tex_size: Vector2 = texture.get_size()
	if Rect2(Vector2.ZERO, tex_size).has_point(event.position):
		var cloned_event = event.duplicate()
		cloned_event.position = (event.position / tex_size) * Vector2(view.size)
		view.push_input(cloned_event)


func _dragged_by_mouse(event: InputEventMouse):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		is_mouse_holding = event.pressed
		if is_mouse_holding:
			old_pos = event.position
		else:
			var dx = min(720 - pivot_offset.x, pivot_offset.x)
			var dy = min(720 - pivot_offset.y, pivot_offset.y)
			if dy < dx:
				pivot_offset.y += dy if pivot_offset.y > 360 else -dy
			else:
				pivot_offset.x += dx if pivot_offset.x > 360 else -dx
	if event is InputEventMouseMotion:
		if is_mouse_holding:
			pivot_offset += (event.position - old_pos) * scale

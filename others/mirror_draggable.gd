extends TextureRect


@onready var subview := get_parent().get_node("subview2") as SubViewport
var is_mouse_holding := false
var old_pos: Vector2


func _ready() -> void:
	if subview:
		texture = subview.get_texture()


func _gui_input(event: InputEvent) -> void:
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
			pivot_offset.x = clampf(pivot_offset.x, 0.0, 720.0)
			pivot_offset.y = clampf(pivot_offset.y, 0.0, 720.0)

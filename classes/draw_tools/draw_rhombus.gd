@tool
class_name DrawRhombus
extends Draw

@export_range(0.0, 100.0, 0.001, "or_greater", "hide_slider")
var width := 100.0:
	set(v):
		width = max(0.0, v)
		queue_redraw()
@export_range(0.0, 100.0, 0.001, "or_greater", "hide_slider")
var height := 100.0:
	set(v):
		height = max(0.0, v)
		queue_redraw()


func _get_points() -> PackedVector2Array:
	return PackedVector2Array([
		Vector2(0, -height / 2),
		Vector2(width / 2, 0),
		Vector2(0, height / 2),
		Vector2(-width / 2, 0)
	])

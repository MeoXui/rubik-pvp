@tool
class_name DrawEye
extends Draw


var is_open := true:
	set(v):
		is_open = v
		border_color.a = 1.0 if v else 0.5
		queue_redraw()
var is_blink := false


func _init() -> void:
	fill = false
	fill_color.a = 0


func _validate_property(property: Dictionary) -> void:
	super._validate_property(property)
	if property.name in ["fill", "fill_color"]:
		fill = false
		fill_color.a = 0
		property.usage |= PROPERTY_USAGE_READ_ONLY


func _switch():
	is_open = !is_open


func _draw() -> void:
	if not border:
		return
	draw_arc(Vector2(0, -20), 35, PI/4, 3*PI/4, 15, border_color, border_size)
	if is_open:
		draw_arc(Vector2(0, 20), 35, 7*PI/4, 5*PI/4, 15, border_color, border_size)
		draw_circle(Vector2.ZERO, 10, border_color,fill, border_size)
	else:
		draw_arc(Vector2(0, -30), 35, PI/4, 3*PI/4, 15, border_color, border_size)


func get_points() -> PackedVector2Array:
	return []

@tool @abstract
class_name Draw
extends Control


@export var border := true:
	set(v):
		border = v
		notify_property_list_changed()
		queue_redraw()
@export var border_color := Color.WHITE:
	set(v):
		border_color = v
		queue_redraw()
@export_range(0.0, 10.0, 0.1, "or_greater", "hide_slider")
var border_size := 2.0:
	set(v):
		border_size = max(0.0, v)
		queue_redraw()
@export var fill := false:
	set(v):
		fill = v
		notify_property_list_changed()
		queue_redraw()
@export var fill_color := Color.WHITE:
	set(v):
		fill_color = v
		queue_redraw()


var points := PackedVector2Array():
	get:
		if not points.size():
			points = get_points()
		return points


func _validate_property(property: Dictionary) -> void:
	if property.name in ["border_color", "border_side"]:
		property.usage = PROPERTY_USAGE_DEFAULT if border else PROPERTY_USAGE_NO_EDITOR
	if property.name in ["fill_color"]:
		property.usage = PROPERTY_USAGE_DEFAULT if fill else PROPERTY_USAGE_NO_EDITOR


func _draw() -> void:
	if fill: draw_colored_polygon(points, fill_color)
	if border:
		points.append(points[0])
		draw_polyline(points, border_color, border_size)
		points.remove_at(points.size() - 1)


@abstract
func get_points() -> PackedVector2Array


func e_pow_i(angle: float) -> Vector2:
	angle /= TAU
	angle -= floor(angle) if angle >= 0 else ceil(angle)
	angle *= TAU
	return(Vector2(cos(angle), sin(angle)))

@tool
class_name DrawArrow
extends Draw


@export_range(0.0, 100.0, 0.001, "or_greater", "hide_slider")
var rads: PackedFloat32Array = [40.0, 48.0, 56.0]:
	set(v):
		rads = v
		queue_redraw()


func get_points() -> PackedVector2Array:
	var key_points: PackedVector2Array = [
		rads[1] * e_pow_i(4*PI/12),
		rads[2] * e_pow_i(5*PI/12),
		rads[2] * e_pow_i(8*PI/12),
		rads[1] * e_pow_i(7*PI/12),
		rads[0] * e_pow_i(8*PI/12),
		rads[0] * e_pow_i(5*PI/12)
	]
	var draw_points := PackedVector2Array()
	for i in range(key_points.size()):
		var p1 := key_points[i-1]
		var p2 := key_points[i]
		draw_points.append_array(get_elip_arc(Vector2(0, 30), p1, p2))
	return draw_points


static func get_elip_arc(o: Vector2, p1: Vector2, p2: Vector2, ste: int = 10) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var dis: float = p2.x - p1.x
	if abs(dis) < 0.001: return pts
	for t in range(ste):
		var x: float = p1.x + t * dis / ste
		pts.append(Vector2(x, f_elip_arc(p1.length(), p2.length(), p1.x, p2.x, x)) - o)
	return pts


static func f_elip_arc(r1, r2, sta, end, x : float) -> float:
	var y: float = x - end
	y = y * (r1 - r2)
	y = y / (sta - end)
	y = y + r2
	y = y * y - x * x
	return sqrt(y)

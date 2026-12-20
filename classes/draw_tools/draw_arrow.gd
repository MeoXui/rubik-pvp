@tool
class_name DrawArrow
extends Draw

@export_range(0.0, 100.0, 0.001, "or_greater", "hide_slider")
var rads: PackedFloat32Array = [40.0, 48.0, 56.0]:
	set(v):
		rads = v
		queue_redraw()


class Pt:
	var r: float
	var a: float
	func _init(radius: float, angle: float) -> void:
		r = radius
		a = angle


func _get_points() -> PackedVector2Array:
	var listPt = [
		Pt.new(rads[1], 4*PI/12),
		Pt.new(rads[2], 5*PI/12),
		Pt.new(rads[2], 8*PI/12),
		Pt.new(rads[1], 7*PI/12),
		Pt.new(rads[0], 8*PI/12),
		Pt.new(rads[0], 5*PI/12)
	]
	var pts := PackedVector2Array()
	for i in range(listPt.size()):
		var pt1 = listPt[i-1]
		var pt2 = listPt[i]
		var sta = pt1.r * cos(pt1.a)
		var end = pt2.r * cos(pt2.a)
		var ste = (end - sta) / 10
		for t in range(9):
			var x = sta + t * ste
			pts.append(Vector2(x, f(pt1.r, pt2.r, sta, end, x) - 30))
	return pts


func f(r1, r2, sta, end, x : float) -> float:
	var y: float = x - end
	y = y * (r1 - r2)
	y = y / (sta - end)
	y = y + r2
	y = y * y - x * x
	return sqrt(y)

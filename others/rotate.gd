class_name Rotate
extends Node


static var HOLD := new()


var axis = null:
	set(v):
		if v != null:
			axis = [0, 1, -1][v % 3]
		else:
			side = null
			direct = 0
var side = null
var direct := 0:
	set(v):
		direct = [0, 1, 2, -1][v % 4]
var invert : Rotate:
	get():
		return new(axis, side, -direct)
var is_hold: bool:
	get():
		return !direct
var is_axis_rotate: bool:
	get():
		return side == null and direct
var is_side_rotate: bool:
	get():
		return side != null and direct


func _init(a = null, s = null, d: int = 0) -> void:
	direct = d
	side = s
	axis = a


func multiply(r2: Rotate) -> Rotate:
	if r2.is_hold:
		return self
	if is_axis_rotate and r2.is_side_rotate or is_hold:
		direct = r2.direct
		side = r2.side
		axis = r2.axis
	if is_side_rotate and r2.is_side_rotate:
		push_error("Cannot product 2 side rotations!")
	if axis == r2.axis:
		return self
	var v = [0, 1, -1]
	var d = v[r2.axis - axis] * r2.direct
	v.erase(axis)
	v.erase(r2.axis)
	direct *= d
	if side:
		side *= d
	axis = v[0]
	return self


static func product(r1: Rotate, r2: Rotate) -> Rotate:
	return r1.duplicate().multiply(r2)


func _to_string() -> String:
	if is_hold:
		return "HOLD"
	var s: String = "Rotate "
	if is_side_rotate:
		s += "side " + str(side) + " ⊥ "
	s += "XYZ"[axis] + "-axis "
	s += ["cancel", "forward", "twice", "reverse"][direct]
	return s

class_name Rota
extends Node


var axis: Variant = null:
	set(v):
		if v != null && direct:
			axis = [0, 1, -1][v % 3]
var side: Variant = null:
	set(v):
		side = v if direct else null
var direct := 0:
	set(v):
		direct = [0, 1, 2, -1][v % 4]
		side = side
		axis = axis
var invert : Rota:
	get():
		return new(axis, side, -direct)


func _init(a: Variant = null, s: Variant = null, d: int = 0) -> void:
	direct = d
	side = s
	axis = a


static func composite(r1: Rota, r2: Rota) -> Rota:
	if r2 == HOLD:
		return r1
	if r1 == HOLD:
		return HOLD
	if (r1.side == null) && (r2.side != null):
		return r2
	if (r1.side != null) && (r2.side != null):
		push_error("Cannot composite!")
	if r1.axis == r2.axis:
		return r1
	var v = [0, 1, -1]
	var d = v[r2.axis - r1.axis]
	v.erase(r1.axis)
	v.erase(r2.axis)
	var s = r1.side if r1.side == null else r1.side * d
	var a = v[0]
	return new(a, s, r1.direct * d)


static var hold_name = "±H"
static var axis_names := PackedStringArray([
	"+X", "-X", "+Y", "-Y", "+Z", "-Z"
])
static var r3_names := PackedStringArray([
	"+R", "-R", "+M", "-M", "+L", "-L",
	"+U", "-U", "+E", "-E", "+D", "-D",
	"+F", "-F", "+S", "-S", "+B", "-B"
])


static var HOLD := new()
static var axis_values = {
	"±H" : HOLD,
	"+X" : Rota.new( 0, null, 1), "-X" : Rota.new( 0, null, -1),
	"+Y" : Rota.new( 1, null, 1), "-Y" : Rota.new( 1, null, -1),
	"+Z" : Rota.new(-1, null, 1), "-Z" : Rota.new(-1, null, -1),
}
static var r3_values = {
	"+R" : Rota.new( 0,  1,  1), "-R" : Rota.new( 0,  1, -1),
	"+M" : Rota.new( 0,  0, -1), "-M" : Rota.new( 0,  0,  1),
	"+L" : Rota.new( 0, -1, -1), "-L" : Rota.new( 0, -1,  1),
	
	"+U" : Rota.new( 1,  1,  1), "-U" : Rota.new( 1,  1, -1),
	"+E" : Rota.new( 1,  0, -1), "-E" : Rota.new( 1,  0,  1),
	"+D" : Rota.new( 1, -1, -1), "-D" : Rota.new( 1, -1,  1),
	
	"+F" : Rota.new(-1,  1,  1), "-F" : Rota.new(-1,  1, -1),
	"+S" : Rota.new(-1,  0,  1), "-S" : Rota.new(-1,  0, -1),
	"+B" : Rota.new(-1, -1, -1), "-B" : Rota.new(-1, -1,  1),
}

func _to_string() -> String:
	if direct == 0:
		return "HOLD"
	if side == null:
		return "XYZ"[axis] + "(" + str(direct) + ")"
	return "XYZ"[axis] + "(" + str(side) + ", " + str(direct) + ")"

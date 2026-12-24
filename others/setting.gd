extends Control


var mode := 0
var turnbased := false
var rubiksize := 3


var get_set_colors = {
	Vector3i(0, 1, 0) : Color.WHITE,
	Vector3i(0, -1, 0) : Color.YELLOW,
	Vector3i(0, 0, 1) : Color.RED,
	Vector3i(0, 0, -1) : Color.ORANGE,
	Vector3i(1, 0, 0) : Color.BLUE,
	Vector3i(-1, 0, 0) : Color.GREEN
}

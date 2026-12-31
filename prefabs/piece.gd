extends Control


var cor: Vector3i  #vị trí đúng trong không gian logic
var cur: Vector3i  #vị trí hiện tại trong không gian logic
var nor: Vector3i: #vecto pháp tuyến trong không gian logic
	get:
		return cur/3


@onready var p1 = $projection2/projection1


func _ready() -> void:
	cur = cor
	goto_dis_pos()
	p1.rotation -= PI / 2 * min(nor.x, nor.y, nor.z)
	for layer in p1.get_children():
		layer.fill_color = Setting.get_set_colors[nor]
		layer.fill_color.a = 0.5
	$"..".rotating.connect(_rotate)


func _rotate(rotate: Rotate):
	var a0 = (rotate.axis + 3) % 3
	var a1 = (rotate.axis + 1) % 3
	var a2 = (rotate.axis + 2) % 3
	if rotate.side:
		rotate.side = Setting.get_rubik_sides[rotate.side]
	if not rotate.side:
		var m = -cor[a1]
		cor[a1] = cor[a2] * rotate.direct
		cor[a2] = m * rotate.direct
	if rotate.side in [null, sign(cur[a0])]:
		rotation += PI / 3 * (abs(nor[a1]) - abs(nor[a2]))
		var m = -cur[a1]
		cur[a1] = cur[a2] * rotate.direct
		cur[a2] = m * rotate.direct
		p1.rotation += PI / 2 * rotate.direct
		goto_dis_pos()


func goto_dis_pos():
	position = get_node("../loca" + str(hash(cur))).position


func is_right_pos() -> bool:
	return cur == cor


func _on_btn_debug_pressed() -> void:
	#print_debug(name)
	print_debug(cor)
	#print_debug(cur)
	#print_debug("right position: " + str(is_right_pos()))
	pass

extends Control


@export
var testing_piece := false


var cor: Vector3i  #vị trí đúng trong không gian logic
var cur: Vector3i  #vị trí hiện tại trong không gian logic
var nor: Vector3i: #vecto pháp tuyến trong không gian logic
	get:
		return cur/3


func _ready() -> void:
	cur = cor
	goto_dis_pos()
	$t2/t1.rotation -= PI / 2 * min(nor.x, nor.y, nor.z)
	for layer in $t2/t1.get_children():
		layer.fill_color = Setting.get_set_colors[nor]
		layer.fill_color.a = 0.5
	if not testing_piece:
		connect_side_buttons(get_parent())
		connect_axis_buttons(get_parent())
	else:
		remove_from_group("Pieces")
		add_to_group("TestPieces")


func _rota(rota: Rota):
	var a1 = (rota.axis + 1) % 3
	var a2 = (rota.axis + 2) % 3
	if not rota.side:
		var m = -cor[a1]
		cor[a1] = cor[a2] * rota.direct
		cor[a2] = m * rota.direct
	if rota.side in [null, sign(cur[(rota.axis + 3) % 3])]:
		rotation += PI / 3 * (abs(nor[a1]) - abs(nor[a2]))
		var m = -cur[a1]
		cur[a1] = cur[a2] * rota.direct
		cur[a2] = m * rota.direct
		$t2/t1.rotation += PI / 2 * rota.direct
		goto_dis_pos()


func connect_button(rubik: Node, rota, rn):
	var btn_path = "grRota/axis" + "XYZ"[rota.axis] + "/btn" + rn
	rubik.get_node(btn_path).pressed.connect(
		_rota.bind(rota)
	)


func connect_side_buttons(rubik: Node):
	for rn in Rota.r3_names:
		var rota: Rota = Rota.r3_values[rn]
		connect_button(rubik, rota, rn)


func connect_axis_buttons(rubik: Node):
	for rn in Rota.axis_names:
		var rota: Rota = Rota.axis_values[rn]
		connect_button(rubik, rota, rn)


func goto_dis_pos():
	position = get_node("../" + str(cur)).position


func is_right_pos() -> bool:
	return cur == cor


func _on_btn_debug_pressed() -> void:
	#print_debug(cor)
	#print_debug(cur)
	print_debug("right position: " + str(is_right_pos()))
	pass

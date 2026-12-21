extends Control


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
	connect_buttons()


func _rota_side(rota: Rota):
	var a1 = (rota.axis + 1) % 3
	var a2 = (rota.axis + 2) % 3
	if not rota.side:
		_rota_cor(a1, a2, rota.direct)
	if sign(cur[(rota.axis + 3) % 3]) == rota.side:
		_rota_cur(a1, a2, rota.direct)


func _rota_all(rota: Rota):
	var a1 = (rota.axis + 1) % 3
	var a2 = (rota.axis + 2) % 3
	_rota_cor(a1, a2, rota.direct)
	_rota_cur(a1, a2, rota.direct)


func _rota_cor(a1: int, a2: int, d: int):
	var m = -cor[a1]
	cor[a1] = cor[a2] * d
	cor[a2] = m * d


func _rota_cur(a1: int, a2: int, d: int):
	rotation += PI / 3 * (abs(nor[a1]) - abs(nor[a2]))
	var m = -cur[a1]
	cur[a1] = cur[a2] * d
	cur[a2] = m * d
	$t2/t1.rotation += PI / 2 * d
	goto_dis_pos()


func connect_buttons():
	for rn in Rota.r3_names:
		var rota_value: Rota = Rota.r3_values[rn]
		var rota_path = "../grRota/axis" + "XYZ"[rota_value.axis] + "/btn" + rn
		get_node(rota_path).pressed.connect(
			_rota_side.bind(rota_value)
		)
	for rn in Rota.axis_names:
		var rota_value: Rota = Rota.axis_values[rn]
		var rota_path = "../grRota/axis" + "XYZ"[rota_value.axis] + "/btn" + rn
		get_node(rota_path).pressed.connect(
			_rota_all.bind(rota_value)
		)


func goto_dis_pos():
	position = get_node("../" + str(cur)).position


func is_right_pos() -> bool:
	return cur == cor


func _on_btn_debug_pressed() -> void:
	#print_debug(cor)
	#print_debug(cur)
	print_debug("right position: " + str(is_right_pos()))
	pass

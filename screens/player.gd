extends Control


var rota_axis_cd := 0:
	set(v):
		rota_axis_cd = v
		if v <= 0:
			rota_axis_count = 2
var rota_side_cd := 0:
	set(v):
		rota_side_cd = v
		if v <= 0:
			rota_side_count = 1
var rota_axis_count := 2:
	set(v):
		rota_axis_count = v
		if v <= 1:
			rota_axis_cd = 2
var rota_side_count := 1:
	set(v):
		rota_side_count = v
		if v <= 0:
			rota_side_cd = 1

#chỗ này chưa tối ưu, nhớ sửa
func _ready() -> void:
	await get_tree().process_frame
	_on_chage_turn()
	pass # Replace with function body.

#chỗ này chưa tối ưu, nhớ sửa
func _on_chage_turn():
	if name == "Player" + %Connector.is_turn_of:
		_on_come_turn()
	else:
		_on_end_turn()
	

#chỗ này chưa tối ưu, nhớ sửa
func _on_come_turn():
	if not Setting.turnbased:
		return
	$view1/grRota.visible = true

#chỗ này chưa tối ưu, nhớ sửa
func _on_end_turn():
	if not Setting.turnbased:
		$view1/grRota.visible = true
		return
	$view1/grRota.visible = false
	if rota_axis_cd > 0:
		rota_axis_cd -= 1
	if rota_side_cd > 0:
		rota_side_cd -= 1

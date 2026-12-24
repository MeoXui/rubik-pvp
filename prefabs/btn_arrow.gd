extends Button


func _ready() -> void:
	for rn in Rota.axis_names + Rota.r3_names:
		if name == ("btn" + rn):
			pressed.connect(
				%Recorder._on_record.bind(rn)
			)
			break

#chỗ này chưa tối ưu, nhớ sửa
func _process(delta: float) -> void:
	if not Setting.turnbased:
		visible = true
		return
	if name.substr(3) in Rota.axis_names:
		if $"../../../..".rota_axis_count > 0:
			visible = true
		else:
			visible = false
	else:
		if $"../../../..".rota_side_count > 0:
			visible = true
		else:
			visible = false

#chỗ này chưa tối ưu, nhớ sửa
func _on_pressed() -> void:
	var connector = $"../../../../../Connector"
	if name.substr(3) in Rota.axis_names:
		if Setting.turnbased and connector.free_turn <= 0:
			$"../../../..".rota_axis_count -= 1
		return
	else:
		if Setting.turnbased:
			$"../../../..".rota_side_count -= 1
	if connector:
		if connector.free_turn > 0:
			connector.free_turn -= 1

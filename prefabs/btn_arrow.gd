extends Button


func _ready() -> void:
	for rn in Rota.axis_names + Rota.r3_names:
		if name == ("btn" + rn):
			pressed.connect(
				%Recorder._on_record.bind(rn)
			)
			break


func _on_pressed() -> void:
	var connector = $"../../../../../Connector"
	if name.substr(3) in Rota.axis_names:
		return
	if connector:
		if connector.free_turn > 0:
			connector.free_turn -= 1

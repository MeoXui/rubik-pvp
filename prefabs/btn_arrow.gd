extends Button


func _ready() -> void:
	for rn in Rota.r3_names:
		if name == ("btn" + rn):
			pressed.connect(
				%Recorder._add_history.bind(rn)
			)
			break
	for rn in Rota.axis_names:
		if name == ("btn" + rn):
			pressed.connect(
				%Recorder._on_rota_axis.bind(rn)
			)
			break

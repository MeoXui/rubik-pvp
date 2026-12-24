extends Button


func _ready() -> void:
	for rn in Rota.axis_names + Rota.r3_names:
		if name == ("btn" + rn):
			pressed.connect(
				%Recorder._on_record.bind(rn)
			)
			break

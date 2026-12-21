extends Node

var absolute_histories: Array[Rota] = []
var relative_histories: Array[Rota] = []
var memories: Array[Rota] = []


func _add_history(rota_name: String):
	if rota_name in Rota.axis_names:
		return
	absolute_histories.append(Rota.r3_values[rota_name])
	relative_histories.append(Rota.r3_values[rota_name])


func _add_memory(rota_name: String):
	if rota_name in Rota.axis_names:
		return
	if Setting.turnbased:
		memories.clear()
	memories.append(Rota.r3_values[rota_name])


func _on_rota_axis(rota_name: String):
	if not rota_name in Rota.axis_names:
		return
	absolute_histories.append(Rota.axis_values[rota_name])
	var rota: Rota = Rota.axis_values[rota_name]
	for i in range(relative_histories.size()):
		relative_histories[i] = Rota.composite(relative_histories[i], rota)
	for i in range(memories.size()):
		memories[i] = Rota.composite(memories[i], rota)

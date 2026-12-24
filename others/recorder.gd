extends Node


@export var record_memories := false


var abso_histories: Array[Rota] = []
var rela_histories := []
var memories := []


func _on_record(rota: Variant):
	if rota is String:
		var merge_map = Rota.axis_values.duplicate()
		merge_map.merge(Rota.r3_values)
		rota = merge_map[rota]
	rota = rota as Rota
	abso_histories.append(rota)
	if rota.is_axis_rota:
		rela_histories = rela_histories.map(
			func(elm): return Rota.product(elm, rota)
		)
		memories = memories.map(
			func(elm): return Rota.product(elm, rota)
		)
		return
	rela_histories.append(rota)
	if record_memories:
		if Setting.turnbased:
			memories.clear()
		memories.append(rota)


func _on_rewind(rota: Variant):
	if rota is String:
		var merge_map = Rota.axis_values.duplicate()
		merge_map.merge(Rota.r3_values)
		rota = merge_map[rota]
	rota = rota as Rota
	if rota.is_axis_rota:
		abso_histories.pop_back()
		rela_histories = rela_histories.map(
			func(elm): return Rota.product(elm, rota)
		)
		memories = memories.map(
			func(elm): return Rota.product(elm, rota)
		)
		return
	var temp := []
	while true:
		temp.insert(0, abso_histories.pop_back())
		if temp[0].side != null:
			temp.pop_front()
			break
		pass
	abso_histories.append_array(temp as Array[Rota])
	rela_histories.pop_back()
	

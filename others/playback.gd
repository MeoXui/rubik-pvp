extends Node


@export_range(0.001, 1000, 0.001, "or_greater")
var play_speed := 5.0


func rota_piece(rota: Rota, record: bool = true):
	if record:
		for node in $"../view1".get_children():
			if node.name.contains("piece"):
				node._rota(rota)
		%Recorder.abso_histories.append(rota)
		%Recorder.rela_histories.append(rota)
	else:
		for node in $"../TestRubik".get_children():
			if node.name.contains("piece"):
				node._rota(rota)


func play(rotas: Array[Rota], record: bool = true, step: int = -1):
	get_tree().set_group("PBtn", "disabled", true)
	for rota in rotas:
		if play_speed < INF or 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rota_piece(rota, record)
		step -= 1
		if not step:
			break
	get_tree().set_group("PBtn", "disabled", false)


func play_random(record: bool = true, step: int = 27):
	get_tree().set_group("PBtn", "disabled", true)
	var axes = [0, 1, -1]
	step += [-1, 0, 0, 1].pick_random()
	var rota = Rota.HOLD
	for i in range(step):
		var axis = axes.pick_random()
		var side = [-1, 1].pick_random()
		var direct = rota.direct
		if axis == rota.axis:
			axes.erase(axis)
			if side != rota.side:
				direct *= -1
		else:
			axes = [0, 1, -1]
			direct = [-1, 1].pick_random()
		if play_speed < INF or 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rota = Rota.new(axis, side, direct)
		rota_piece(rota, record)
	get_tree().set_group("PBtn", "disabled", false)


#chay lai lich su phep xoay
func play_histories(record: bool = false, absolute: bool = false):
	pass


#tua nguoc lich su phep xoay
func rewind_histories(record: bool = false, abso: bool = false, step: int = -1):
	get_tree().set_group("PBtn", "disabled", true)
	var rota = Rota.HOLD
	var temp = []
	var temp_invert = []
	while (%Recorder.abso_histories if abso else %Recorder.rela_histories).size():
		if play_speed < INF or 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rota = (%Recorder.abso_histories if abso else %Recorder.rela_histories)[-1]
		if record:
			temp.insert(0, rota)
			temp_invert.append(rota.invert)
		rota = rota.invert
		for node in $"../view1".get_children():
			if node.name.contains("piece"):
				node._rota(rota)
		%Recorder._on_rewind(rota)
		step -= 1
	temp.append_array(temp_invert)
	%Recorder.abso_histories.append_array(temp)
	%Recorder.rela_histories.append_array(temp)
	get_tree().set_group("PBtn", "disabled", false)


#tua nguoc ky uc phep xoay
func rewind_memories(record: bool = true, step: int = 1):
	get_tree().set_group("PBtn", "disabled", true)
	var rota = Rota.HOLD
	var temp = []
	while step and %Recorder.memories.size():
		if play_speed < INF or 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rota = %Recorder.memories.pop_back().invert
		if record:
			temp.append(rota)
		for node in $"../view1".get_children():
			if node.name.contains("piece"):
				node._rota(rota)
		step -= 1
	%Recorder.abso_histories.append_array(temp)
	%Recorder.rela_histories.append_array(temp)
	get_tree().set_group("PBtn", "disabled", false)


#dung

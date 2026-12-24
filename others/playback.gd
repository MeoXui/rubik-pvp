extends Node


@export_range(0.001, 1000, 0.001, "or_greater")
var play_speed := 5.0


func play_random(record: bool = true, step: int = 27):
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
		if record:
			get_tree().call_group("Pieces", "_rota", rota)
			%Recorder.abso_histories.append(rota)
			%Recorder.rela_histories.append(rota)
		else:
			get_tree().call_group("TestPieces", "_rota", rota)


#chay lai lich su phep xoay
func play_histories(record: bool = false, absolute: bool = false):
	pass


#tua nguoc lich su phep xoay
func rewind_histories(record: bool = false, abso: bool = false):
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
		get_tree().call_group("Pieces", "_rota", rota)
		%Recorder._on_rewind(rota)


#tua nguoc ky uc phep xoay
func rewind_memories(record: bool = false):
	pass


#dung

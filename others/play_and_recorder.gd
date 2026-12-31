extends Node

@export_range(0.001, 1000, 0.001, "or_greater")
var play_speed := 10.0


var abso_histories: Array[Rotate] = []
var rela_histories := []
var memories := []


var runtime:
	get():
		if play_speed == INF or rela_histories.size() / play_speed < get_process_delta_time():
			return get_tree().process_frame
		return get_tree().create_timer(rela_histories.size() / play_speed * 1.25).timeout


func play(rotates: Array[Rotate], record: bool = true, step: int = -1):
	get_tree().set_group("PBtn", "disabled", true)
	for r in rotates:
		if play_speed < INF and 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		$"..".rotating.emit(r)
		if record: _on_record(r)
		step -= 1
		if not step: break
	get_tree().set_group("PBtn", "disabled", false)


func play_random(record: bool = true, step: int = [30, 31].pick_random()):
	get_tree().set_group("PBtn", "disabled", true)
	var axes = [0, 1, -1]
	var rotate = Rotate.HOLD
	for i in range(step):
		var axis = axes.pick_random()
		var side = [-1, 1].pick_random()
		var direct = rotate.direct * (1 if side == rotate.side else -1)
		if axis == rotate.axis:
			axes.erase(axis)
		else:
			axes = [0, 1, -1]
			direct = [-1, 1].pick_random()
		if play_speed < INF and 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rotate = Rotate.new(axis, side, direct)
		$"..".rotating.emit(rotate)
		if record: _on_record(rotate)
	get_tree().set_group("PBtn", "disabled", false)


func _on_record(rotate: Variant, record_memories := false):
	if rotate is String:
		var merge_map = Setting.axis_values.duplicate()
		merge_map.merge(Setting.r3_values)
		rotate = merge_map[rotate]
	rotate = rotate as Rotate
	abso_histories.append(rotate)
	if rotate.is_axis_rotate:
		for r in rela_histories:
			r.multiply(rotate)
		for r in memories:
			r.multiply(rotate)
		return
	rela_histories.append(rotate)
	if record_memories:
		if Setting.turnbased:
			memories.clear()
		memories.append(rotate)


func _on_rewind(rotate: Variant):
	if rotate is String:
		var merge_map = Setting.axis_values.duplicate()
		merge_map.merge(Setting.r3_values)
		rotate = merge_map[rotate]
	rotate = rotate as Rotate
	if rotate.is_axis_rotate:
		abso_histories.pop_back()
		for r in rela_histories:
			r.multiply(rotate)
		for r in memories:
			r.multiply(rotate)
		return
	var temp := []
	while abso_histories.size():
		temp.insert(0, abso_histories.pop_back())
		if temp[0].side != null:
			temp.pop_front()
			break
	abso_histories.append_array(temp as Array[Rotate])
	rela_histories.pop_back()


func play_histories(record: bool = false, absolute: bool = false):
	get_tree().set_group("PBtn", "disabled", true)
	
	get_tree().set_group("PBtn", "disabled", false)


func rewind_histories(record: bool = false, absolute: bool = false, step: int = -1):
	get_tree().set_group("PBtn", "disabled", true)
	var rotate = Rotate.HOLD
	var temp = []
	var temp_invert = []
	while (abso_histories if absolute else rela_histories).size():
		if play_speed < INF and 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rotate = (abso_histories if absolute else rela_histories)[-1]
		if record:
			temp.insert(0, rotate)
			temp_invert.append(rotate.invert)
		rotate = rotate.invert
		$"..".rotating.emit(rotate)
		_on_rewind(rotate)
		step -= 1
		if not step: break
	temp.append_array(temp_invert)
	temp.all(func(r): _on_record(r))
	get_tree().set_group("PBtn", "disabled", false)


func rewind_memories(record: bool = true, step: int = 1):
	get_tree().set_group("PBtn", "disabled", true)
	var rotate := Rotate.HOLD
	while memories.size():
		if play_speed < INF and 1.0 / play_speed > get_process_delta_time():
			await get_tree().create_timer(1.0 / play_speed).timeout
		rotate = memories.pop_back()
		rotate = rotate.invert
		if record:
			_on_record(rotate)
		$"..".rotating.emit(rotate)
		_on_rewind(rotate)
		step -= 1
		if not step: break
	get_tree().set_group("PBtn", "disabled", false)


func pause():
	pass


func stop():
	pass

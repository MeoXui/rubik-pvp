extends Control


var sta_loca: Control = null:
	set(v):
		sta_loca = v
		end_loca = end_loca
		start_selecting.emit()
var end_loca: Control = null:
	set(v):
		end_loca = v if sta_loca else null


var is_mouse_holding := false
signal start_selecting()
signal end_selecting()
signal use_turns(rotate: Rotate)
signal rotating(rotate: Rotate)
signal rotate_side_on_off(is_on: bool)
signal rotate_axis_on_off(is_on: bool)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_mouse_holding = true
		else:
			is_mouse_holding = false
			end_selecting.emit()
			if sta_loca and end_loca:
				rotate(end_loca.rotate_name)
			sta_loca = null
			end_loca = null


func rotate(rotate_name: String):
	if rotate_name and rotate_name != "±H":
		var r = Rotate.HOLD
		if rotate_name in Setting.axis_rotate_names:
			r = Setting.axis_rotate_values[rotate_name]
			rotating.emit(r)
		if Setting.rubiksize == 3 and rotate_name in Setting.r3_rotate_names:
			r = Setting.r3_rotate_values[rotate_name]
			rotating.emit(r)
		use_turns.emit(r)
		%Recorder._on_record(r, true)


func _on_btn_play_pressed() -> void:
	pass # Replace with function body.


func _on_btn_rewind_pressed() -> void:
	var spn_speed: SpinBox = $"../../../btns_ctn/ctn_play/spn_speed"
	%Recorder.play_speed = spn_speed.value
	await %Recorder.rewind_histories()


func _on_btn_random_pressed() -> void:
	var spn_random: SpinBox = $"../../../btns_ctn/ctn_random/spn_random"
	var spn_speed: SpinBox = $"../../../btns_ctn/ctn_play/spn_speed"
	%Recorder.play_speed = spn_speed.value
	%Recorder.play_random(true, spn_random.value)

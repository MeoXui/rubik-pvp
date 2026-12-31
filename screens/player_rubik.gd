extends Control


var is_free_turn_started := false
var is_free_turn_ended := false:
	set(v):
		is_free_turn_ended = v
		if v:
			rotate_axis_cd = 0
			rotate_side_cd = 0
			$mirror1/ctn_turn/txt_side.visible = false
			$mirror1/ctn_turn/txt_axis.visible = true
			$mirror1/ctn_turn/btn_end.visible = true
			for p in rivals:
				p.get_node("subview1/Rubik").use_turns.connect(cross_connecting)


@export var rivals: Array[Control]


var rotate_axis_cd := 0:
	set(v):
		rotate_axis_cd = v
		if v <= 0:
			rotate_axis_count = 2
			$subview1/Rubik.rotate_axis_on_off.emit(true)
var rotate_side_cd := 0:
	set(v):
		rotate_side_cd = v
		if v <= 0:
			rotate_side_count = 1
			$subview1/Rubik.rotate_side_on_off.emit(true)
var rotate_axis_count := 6:
	set(v):
		rotate_axis_count = v
		update_text()
		if v == 1:
			rotate_axis_cd = 2
		if v <= 0:
			$subview1/Rubik.rotate_axis_on_off.emit(false)
var rotate_side_count := 1:
	set(v):
		rotate_side_count = v
		update_text()
		if v == 0:
			rotate_side_cd = 1
		if v <= 0:
			$subview1/Rubik.rotate_side_on_off.emit(false)


func _ready() -> void:
	$subview1/Rubik.use_turns.connect(_on_use_turns)


func _on_use_turns(rotate: Rotate):
	if rotate.is_hold or not is_free_turn_started:
		return
	if rotate.is_axis_rotate and (is_free_turn_ended or Setting.mode == 2):
		rotate_axis_count -= 1
		return
	if rotate.is_side_rotate:
		rotate_side_count -= 1
		if not is_free_turn_ended:
			%Controller.free_turn -= 1


func _on_turn_comes():
	$mirror1/txt_name.visible = true
	$mirror1/ctn_turn.visible = true
	$mirror1.passevent = true


func _on_turn_outs():
	$mirror1/txt_name.visible = false
	$mirror1/ctn_turn.visible = false
	$mirror1.passevent = false
	if rotate_axis_cd > 0:
		rotate_axis_cd -= 1
	if rotate_side_cd > 0:
		rotate_side_cd -= 1


func cross_connecting(roteta: Rotate):
	if roteta.is_axis_rotate:
		return
	$subview1/Rubik/Recorder.play([roteta] as Array[Rotate])
	$subview1/Rubik/Recorder.rewind_memories()


func update_text():
	if is_free_turn_ended or Setting.mode == 2:
		$mirror1/ctn_turn/txt_axis.text = "Axis rotates: " + str(rotate_axis_count)
	if not is_free_turn_ended:
		$mirror1/ctn_turn/txt_side.text = "Side rotates: " + str(rotate_side_count)


func _on_btn_debug_pressed() -> void:
	#print_debug($subview1/Rubik/Recorder.memories)
	pass # Replace with function body.

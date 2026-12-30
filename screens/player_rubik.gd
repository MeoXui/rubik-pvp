extends Control


var is_free_turn_started := false
var is_free_turn_ended := false:
	set(v):
		is_free_turn_ended = v
		if v:
			rota_axis_count = 2
			rota_side_count = 1
			$mirror1/ctn_turn/txt_side.visible = false
			$mirror1/ctn_turn/txt_axis.visible = true
			$mirror1/ctn_turn/btn_end.visible = true


@export var rivals: Array[Control]


var rota_axis_cd := 0:
	set(v):
		rota_axis_cd = v
		if v <= 0:
			rota_axis_count = 2
var rota_side_cd := 0:
	set(v):
		rota_side_cd = v
		if v <= 0:
			rota_side_count = 1
var rota_axis_count := 6:
	set(v):
		rota_axis_count = v
		update_text()
		if v == 1:
			rota_axis_cd = 2
var rota_side_count := 1:
	set(v):
		rota_side_count = v
		update_text()
		if v == 0:
			rota_side_cd = 1


func _ready() -> void:
	$subview1/Rubik.rotating.connect(_on_rotate)


func _on_rotate(rotate: Rotate):
	if rotate.is_hold or not is_free_turn_started:
		return
	if rotate.is_axis_rotate and (is_free_turn_ended or Setting.mode == 2):
		rota_axis_count -= 1
		return
	rota_side_count -= 1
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
	if rota_axis_cd > 0:
		rota_axis_cd -= 1
	if rota_side_cd > 0:
		rota_side_cd -= 1


func update_text():
	if is_free_turn_ended:
		$mirror1/ctn_turn/txt_axis.text = "Axis rotates: " + str(rota_axis_count)
	else:
		$mirror1/ctn_turn/txt_side.text = "Side rotates: " + str(rota_side_count)
	

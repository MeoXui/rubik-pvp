extends Control


@onready var btn_back: Button = $btn_back


@onready var ctn_fst: HBoxContainer = $margin/ctn_fst
@onready var ctn_off: Control = $margin/ctn_off
@onready var ctn_on: Control = $margin/ctn_on
@onready var ctn_ext: VBoxContainer = $margin/ctn_ext
@onready var ctn_tes: VBoxContainer = $margin/ctn_tes
@onready var ctn_typ: Control = $margin/ctn_typ
@onready var ctn_rub: ScrollContainer = $margin/ctn_rub


@onready var back_list := [ctn_fst]


var nextscreen : String = ""


func _ready() -> void:
	#await get_tree().process_frame
	#go_to_screen()
	pass


func _on_btn_setting_pressed() -> void:
	pass # Replace with function body.


func _on_btn_back_pressed() -> void:
	if back_list.size() > 1:
		back_list.pop_back().visible = false
		back_list.back().visible = true
	if back_list.size() <= 1:
		Setting.online = false
		Setting.mode = 1
		nextscreen = ""
		Setting.rubiksize = 3
		btn_back.visible = false


func _on_btn_line_pressed(online: bool) -> void:
	Setting.online = online
	nextscreen = "res://screens/battle.tscn"
	if online:
		back_list.append(ctn_on)
		ctn_on.visible = true
	else:
		back_list.append(ctn_off)
		ctn_off.visible = true
	btn_back.visible = true
	ctn_fst.visible = false


func _on_btn_extend_pressed() -> void:
	back_list.append(ctn_ext)
	ctn_ext.visible = true
	btn_back.visible = true
	ctn_fst.visible = false


func _on_btn_mode_pressed(mode: int) -> void:
	Setting.mode = mode
	back_list.append(ctn_typ)
	ctn_typ.get_node("ctn/btn_realtime").disabled = !Setting.online
	ctn_typ.visible = true
	back_list[-2].visible = false


func _on_btn_classic_pressed() -> void:
	Setting.mode = -1
	nextscreen = "res://screens/sample_rubik.tscn"
	back_list.append(ctn_rub)
	ctn_rub.visible = true
	ctn_ext.visible = false


func _on_btn_simulate_pressed() -> void:
	pass # Replace with function body.


func _on_btn_challenge_pressed() -> void:
	pass # Replace with function body.


func _on_btn_type_pressed(turnbased: bool) -> void:
	Setting.turnbased = turnbased
	back_list.append(ctn_rub)
	ctn_rub.visible = true
	ctn_typ.visible = false


func _on_btn_rubik_pressed(rubiksize: int) -> void:
	Setting.rubiksize = rubiksize
	go_to_screen()


func go_to_screen():
	if ResourceLoader.exists(nextscreen):
		get_tree().change_scene_to_file(nextscreen)


func _on_btn_testing_pressed() -> void:
	Setting.mode = -1
	back_list.append(ctn_tes)
	ctn_tes.visible = true
	btn_back.visible = true
	ctn_fst.visible = false


func _on_btn_player_rubick_pressed() -> void:
	nextscreen = "res://screens/player_rubik.tscn"
	go_to_screen()


func _on_btn_battle_scr_pressed() -> void:
	nextscreen = "res://screens/battle.tscn"
	go_to_screen()

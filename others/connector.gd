extends Node


@export
var PlayerA: Control
@export
var PlayerB: Control


@export
var started_random := true
@export_enum("Turnbased:1", "Realtime:0")
var mode:
	set(v):
		mode = v
		Setting.turnbased = bool(v)
		$"../ctn/btnEndTurn".visible = bool(v)


var free_turn := 19:
	set(v):
		free_turn = v
		$"../ctn/ctntxt/txtFreeTurn".text = str(v)
		if v <= 0:
			cross_connecting()
var is_turn_of: String

#chỗ này chưa tối ưu, nhớ sửa
func _ready() -> void:
	mode = int(Setting.turnbased)
	$"../ctn/chkMode".button_pressed = bool(mode)
	$"../ctn/chkMode".text = ["Thời thực", "Theo lượt"][mode]
	await get_tree().process_frame
	is_turn_of = ["A", "B"].pick_random()
	$"../ctn/btnEndTurn".position = get_node("../ctn/pos" + is_turn_of).position
	await get_tree().process_frame
	if started_random: play_random()


func play_random(record: bool = true, step: int = 27):
	await $"../SampleRubik/Playback".play_random(record, step)
	PlayerA.get_node("Playback").play($"../SampleRubik/Recorder".abso_histories)
	PlayerB.get_node("Playback").play($"../SampleRubik/Recorder".abso_histories)


#chỗ này chưa tối ưu, nhớ sửa
func cross_connecting():
	for rn in Rota.r3_names:
		var rota: Rota = Rota.r3_values[rn]
		var btn_path = "grRota/axis" + "XYZ"[rota.axis] + "/btn" + rn
		PlayerA.get_node("view1").get_node(btn_path).pressed.connect(
			PlayerB.get_node("Playback").rewind_memories
		)
		PlayerB.get_node("view1").get_node(btn_path).pressed.connect(
			PlayerA.get_node("Playback").rewind_memories
		)
	for node in PlayerA.get_node("view1").get_children():
		if node.name.contains("piece"):
			node.connect_side_buttons(PlayerB.get_node("view1"))
	for node in PlayerB.get_node("view1").get_children():
		if node.name.contains("piece"):
			node.connect_side_buttons(PlayerA.get_node("view1"))


func _on_chage_mode():
	mode = int($"../ctn/chkMode".button_pressed)
	$"../ctn/chkMode".text = ["Thời thực", "Theo lượt"][mode]


func _on_end_turn() -> void:
	var nextable = ["A", "B"]
	nextable.erase(is_turn_of)
	is_turn_of = nextable.pick_random()
	$"../ctn/btnEndTurn".position = get_node("../ctn/pos" + is_turn_of).position


func _on_chage_turn() -> void:
	pass # Replace with function body.

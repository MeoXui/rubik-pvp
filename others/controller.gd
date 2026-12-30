extends Node


@onready var samp_recor: Node = $"../SampleRubik/subview_ctn/subview1/Rubik/Recorder"
@onready var btns_ctn: VBoxContainer =  $"../SampleRubik/btns_ctn"
@onready var cmr_sample: Camera2D = $"../SampleRubik/cmr_sample"
@onready var ctn_play: HBoxContainer = btns_ctn.get_node("ctn_play")
@onready var ctn_random: HBoxContainer = btns_ctn.get_node("ctn_random")

@onready var btn_refusesA: Button = $"../SampleRubik/ctn_confirms/ctnA/btn_refuses"
@onready var btn_agreesA: Button = $"../SampleRubik/ctn_confirms/ctnA/btn_agrees"
@onready var btn_refusesB: Button = $"../SampleRubik/ctn_confirms/ctnB/btn_refuses"
@onready var btn_agreesB: Button = $"../SampleRubik/ctn_confirms/ctnB/btn_agrees"


@export var players_rubik: Array[Control]
var rubiks: Array[Control]


@onready var free_turn := 0:
	set(v):
		free_turn = v
		$"../ctn_free_turn/txt_turn".text = str(v)
		if free_turn == 0:
			_on_free_turn_ends()


var is_playerA_decided:
	set(v):
		is_playerA_decided = v
		_on_players_decision()
var is_playerB_decided:
	set(v):
		is_playerB_decided = v
		_on_players_decision()
var is_playerA_agree := false
var is_playerB_agree := false


func _ready() -> void:
	if $"../SampleRubik":
		$"../SampleRubik/mirror1".visible = true
		ctn_play.visible = false
		if Setting.mode != -1:
			var step = 27 if Setting.mode else 7
			ctn_random.get_node("spn_random").value = step + [0, 1].pick_random()
			ctn_random.get_node("spn_random").editable = false
	for p in players_rubik:
		rubiks.append(p.get_node("subview1/Rubik"))
	free_turn = 19 if Setting.mode else 9


func _on_btn_agrees_pressed(player: String) -> void:
	if player == "A":
		is_playerA_agree = true
		btn_agreesA.disabled = true
		btn_refusesA.visible = false
		is_playerA_decided = true
	if player == "B":
		is_playerB_agree = true
		btn_agreesB.disabled = true
		btn_refusesB.visible = false
		is_playerB_decided = true


func _on_btn_refuses_pressed(player: String) -> void:
	if player == "A":
		is_playerA_agree = false
		btn_refusesA.disabled = true
		btn_agreesA.visible = false
		is_playerA_decided = true
	if player == "B":
		is_playerB_agree = false
		btn_refusesB.disabled = true
		btn_agreesB.visible = false
		is_playerB_decided = true


func _on_players_decision():
	if is_playerA_agree and is_playerB_agree:
		for r in rubiks:
			r.get_node("Recorder").play(samp_recor.abso_histories)
		players_rubik.shuffle()
		await samp_recor.runtime
		cmr_sample.queue_free()
		for p in players_rubik:
			p.is_free_turn_started = true
			p.get_node("mirror1").passevent = true
			if Setting.turnbased:
				p.rota_side_count = 9 if Setting.mode else 4
				if p != players_rubik[0]:
					p.rota_side_count += 1
			else:
				p.get_node("mirror1/txt_name").visible = false
				p.get_node("mirror1/ctn_turn").visible = false
	elif is_playerA_decided and is_playerB_decided:
		ctn_play.get_node("btn_rewind").press()
		is_playerA_decided = false
		is_playerB_decided = false
		while samp_recor.rela_histories.size():
			await samp_recor.runtime
		btn_refusesA.visible = true
		btn_agreesA.visible = true
		btn_refusesB.visible = true
		btn_agreesB.visible = true
		btn_refusesA.disabled = true
		btn_agreesA.disabled = true
		btn_refusesB.disabled = true
		btn_agreesB.disabled = true
		var step = 27 if Setting.mode else 7
		ctn_random.get_node("spn_random").value = step + [0, 1].pick_random()


func _on_turn_changes():
	players_rubik[0]._on_turn_outs()
	players_rubik[1]._on_turn_comes()
	players_rubik.append(players_rubik.pop_front())


func _on_free_turn_ends():
	$"../ctn_free_turn".visible = false
	players_rubik[1]._on_turn_outs()
	players_rubik[0].is_free_turn_ended = true
	players_rubik[1].is_free_turn_ended = true

extends Control


func _ready() -> void:
	var s = ["Quick", "Standard", "Ranked", "Multi", "Teams", "Simutale", "Practice"][Setting.mode]
	$btns_ctn/ctn_random/txt_mode_step.text = "Mode: " + s + ". Step: "

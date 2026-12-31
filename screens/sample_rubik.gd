extends Control


func _ready() -> void:
	#mode =  0        1           2         3        4        -2          -1
	var s = ["Quick", "Standard", "Ranked", "Multi", "Teams", "Simutale", "Practice"][Setting.mode]
	$btns_ctn/ctn_random/txt_mode_step.text = "Mode: " + s + ". Step: "

extends Control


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
var rota_axis_count := 2:
	set(v):
		rota_axis_count = v
		if v <= 0:
			rota_axis_cd = 2
var rota_side_count := 1:
	set(v):
		rota_side_count = v
		if v <= 0:
			rota_side_cd = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_come_turn():
	if not Setting.turnbased:
		return
	if rota_axis_cd > 0:
		rota_axis_cd -= 1
	if rota_axis_cd > 0:
		rota_axis_cd -= 1


func _on_end_turn():
	if not Setting.turnbased:
		return
	

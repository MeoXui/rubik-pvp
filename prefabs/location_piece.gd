extends Control


var cor: Vector3i
var rotate_name = "±H"
@onready var btn = $btn
@onready var txt = $txt


func _ready() -> void:
	txt.rotation = -rotation * 2 / 3
	txt.pivot_offset = -txt.position
	txt.text = ""
	get_parent().start_selecting.connect(_show_instructions)
	get_parent().end_selecting.connect(_show_instructions)
	var piece := preload("res://prefabs/piece.tscn").instantiate()
	piece.name = "piece" + str(hash(cor))
	piece.cor = cor
	piece.rotation = rotation
	get_parent().add_child(piece)


func _show_instructions():
	if get_parent().sta_loca:
		var start: Vector3i  = get_parent().sta_loca.cor
		var diff: Vector3i = cor - start
		var XYZD = [
			abs(diff.x),
			abs(diff.y),
			abs(diff.z),
			diff.length_squared()
		]
		if 4 in XYZD or 3 in XYZD:
			if 0 in XYZD:
				var a0 = [abs(start.x), abs(start.y), abs(start.z)].find(3)
				var a1 = (a0 + 1) % 3
				var a2 = (a0 + 2) % 3
				var m = a1 if diff[a1] else a2
				var a = a1 if diff[a2] else a2
				var s = start[a]
				var d = (diff[m] > 0) != (m == a1) != (s < int(a != 2)) != (start[a0] < 0)
				rotate_name = ("+" if d else "-") + ["MRL", "EUD", "SFB"][a][s]
				if Setting.display_swipe_instructions:
					txt.text = rotate_name
					txt.pivot_offset = -txt.position
	else:
		rotate_name = "±H"
		txt.text = ""
		_on_up()


func _on_mouse_entered() -> void:
	if btn.disabled:
		return
	if get_parent().sta_loca:
		if $"." == get_parent().sta_loca or (rotate_name != "±H"):
			get_parent().end_loca = $"."
	elif get_parent().is_mouse_holding:
		get_parent().sta_loca = $"."
		_on_down()


func _on_up() -> void:
	btn.text = ""


func _on_down() -> void:
	if Setting.display_swipe_instructions:
		btn.text = "❌"
	get_parent().sta_loca = $"."


func _on_pressed() -> void:
	#print_debug(cor)
	pass # Replace with function body.

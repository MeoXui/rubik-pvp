extends Control


var nextscreen : String = "res://screens/sample_rubik.tscn"


func _ready() -> void:
	await get_tree().process_frame
	go_to_screen()
	pass


func go_to_screen():
	get_tree().change_scene_to_file(nextscreen)

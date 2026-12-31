extends HBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	_keep_at_bottom()


func _keep_at_bottom():
	if $"..":
		var index = $"..".get_child_count() - 1
		if get_index() < index:
			$"..".move_child($".", index)

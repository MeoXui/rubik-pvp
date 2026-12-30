extends HBoxContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	get_parent().child_order_changed.connect(_keep_at_bottom)
	_keep_at_bottom()


func _keep_at_bottom():
	if get_parent():
		var index = get_parent().get_child_count() - 1
		if get_index() < index:
			get_parent().move_child($".", index)

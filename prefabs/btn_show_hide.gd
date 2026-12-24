extends Button


func _process(delta: float) -> void:
	scale = Vector2(1 / $"../".scale.x, 1 / $"../".scale.y)


func _on_pressed() -> void:
	await get_tree().process_frame
	$"../".scale = Vector2(0.3, 0.3) if $"./shape/draw".is_open else Vector2(68.0/720, 48.0/720)

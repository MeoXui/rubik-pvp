extends Control


func _ready() -> void:
	$"..".rotate_axis_on_off.connect(_on_off)
	for a in [-1, 0, 1]:
		for d in [-1, 1]:
			var btn := Button.new()
			var txt := Label.new()
			txt.text = " +-"[d] + "YXZ"[a]
			btn.name = "btn" + txt.text
			txt.name = "txt"
			btn.gui_input.connect(_on_gui_input.bind(txt.text))
			btn.flat = true
			btn.size = Vector2(100, 300)
			txt.add_theme_font_size_override("font_size", 36)
			btn.pivot_offset = btn.size / 2 + Vector2(310, 0) * d
			btn.position = -btn.pivot_offset
			btn.rotation = a * TAU / 3
			txt.rotation = -btn.rotation
			add_child(btn)
			btn.add_child(txt)
			txt.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_MINSIZE)
			txt.pivot_offset = txt.size / 2
			txt.text = ""


func _on_gui_input(event: InputEvent, rotate_name: String) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.double_click:
			$"..".rotate(rotate_name)


func _on_off(is_on: bool):
	visible = is_on

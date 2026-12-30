extends TextureRect


@export var passevent := true
@onready var subview := get_parent().get_node("subview1") as SubViewport


func _ready() -> void:
	if subview:
		texture = subview.get_texture()


func _gui_input(event: InputEvent) -> void:
	if subview and passevent:
		var cloned_event = event.duplicate()
		subview.push_input(cloned_event)

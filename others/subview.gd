extends SubViewport


@export var shared_view := SubViewport


func _ready() -> void:
	world_2d = shared_view.world_2d

extends Control


@export
var testing_rubik := false


func _ready() -> void:
	var v2: Vector2
	await get_tree().process_frame
	for j in [-1.0, 0.0, 1.0]:
		for i in [-1.0, 0.0, 1.0]:
			v2 = position + Vector2(-sqrt(3) * (1.5 - i), 1.5 + i + 2*j) * 50 * z_index
			spawn(Vector3i(i, -j, 3) * z_index, v2, PI/3)
			v2 = position + Vector2(sqrt(3) * (j - i), j + i - 3) * 50 * z_index
			spawn(Vector3i(j, 3, i) * z_index, v2, 0)
			v2 = position + Vector2(sqrt(3) * (1.5 - j), 1.5 + j + 2*i) * 50 * z_index
			spawn(Vector3i(3, -i, j) * z_index, v2, -PI/3)
	queue_free()


func spawn(cor: Vector3i, pos: Vector2, rota: float):
	var loca = LocationPiece.new()
	loca.name = str(cor)
	loca.cor = cor
	loca.is_testing = testing_rubik
	loca.position = pos
	loca.rotation = rota
	loca.size = Vector2.ZERO
	get_parent().add_child(loca)

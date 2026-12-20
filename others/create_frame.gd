extends Control


func _ready() -> void:
	var v2: Vector2
	var k = 3
	await get_tree().process_frame
	for j in [-1.0, 0.0, 1.0]:
		for i in [-1.0, 0.0, 1.0]:
			v2 = position + Vector2(-sqrt(3) * (1.5 - i), 1.5 + i + 2*j) * 50 * z_index
			spawn(Vector3i(i, -j, k) * z_index, v2, PI/3)
			v2 = position + Vector2(sqrt(3) * (j - i), j + i - 3) * 50 * z_index
			spawn(Vector3i(j, k, i) * z_index, v2, 0)
			v2 = position + Vector2(sqrt(3) * (1.5 - j), 1.5 + j + 2*i) * 50 * z_index
			spawn(Vector3i(k, -i, j) * z_index, v2, -PI/3)
	queue_free()


func spawn(cor: Vector3i, pos: Vector2, rota: float):
	var loca = LocationPiece.new()
	loca.name = str(cor)
	loca.cor = cor
	loca.position = pos
	loca.rotation = rota
	get_parent().add_child(loca)

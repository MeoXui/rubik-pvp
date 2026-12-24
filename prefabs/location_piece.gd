class_name LocationPiece
extends Control


var cor: Vector3i
var is_testing := false


func _ready() -> void:
	var piece = preload("res://prefabs/piece.tscn").instantiate()
	piece.name = "piece" + str(cor)
	piece.cor = cor
	piece.testing_piece = is_testing
	piece.rotation = rotation
	get_parent().add_child(piece)

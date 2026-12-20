class_name LocationPiece
extends Control


var cor: Vector3i


func _ready() -> void:
	var piece = preload("res://prefabs/piece.tscn").instantiate()
	piece.cor = cor
	piece.rotation = rotation
	get_parent().add_child(piece)

extends Area3D

@onready var pler = $"../../../Pler"

func _on_body_entered(body):
	if body.name == "Pler":
		get_tree().change_scene_to_file("res://game_over.tscn")
		GameManager.coins = 0

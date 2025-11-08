extends Area3D

@onready var pler = $"../../../Pler"






func _on_body_entered(body):
	get_tree().change_scene_to_file("res://game_over3.tscn")

extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimationPlayer.play("CV")
	await get_tree().create_timer(23). timeout
	get_tree().change_scene_to_file("res://main.tscn")

extends Node3D

@onready var animation_player: AnimationPlayer = $MC/AnimationPlayer

func idle():
	animation_player.speed_scale = 1
	animation_player.play("Stand")

func walk():
	animation_player.speed_scale = 2
	animation_player.play("Walk")

func put():
	animation_player.speed_scale = 3
	animation_player.play("Dapat Jangkrik")

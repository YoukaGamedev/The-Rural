extends Node3D

var direction : Vector3

# Called when the node enters the scene tree for the first time.
func _ready():
	if (direction.length() != 0):
		$AnimationPlayer.play("ban")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

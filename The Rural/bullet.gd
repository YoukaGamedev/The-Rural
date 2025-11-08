extends Node3D

const speed = 200.0

@onready var mesh = $MeshInstance3D
@onready var ray = $RayCast3D
@onready var blood = $blood


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position -= transform * Vector3(0, 0, -speed) * delta
	if ray.is_colliding():
		mesh.visible = false
		blood.emitting = true
		await get_tree().create_timer(1.0).timeout
		queue_free()


func _on_timer_timeout():
	queue_free()

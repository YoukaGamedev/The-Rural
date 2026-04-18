extends Area3D

@onready var anim = $Crickers/AnimationPlayer
var spawn_point: Marker3D
var spawner

func _ready():
	anim.play("Animation")
	body_entered.connect(_on_body_entered)

func connectBodyEntered():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	# GUNAKAN GROUP, BUKAN NAMA
	if body.name == "Pler":
		var tween = create_tween()
		tween.tween_property(
			self,
			"global_position",
			global_position + Vector3.UP * 2,
			0.3
		)
		
		$AudioStreamPlayer.play()
		await get_tree().create_timer(1.0)
		tween.tween_callback(_collect)
	
	if spawner and spawn_point:
		spawner.release_point(spawn_point)

func _collect():
	GameManager.add_coin(1)
	spawner.release_point(spawn_point)
	queue_free()

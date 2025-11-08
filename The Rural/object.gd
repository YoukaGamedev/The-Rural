extends Area3D

@onready var anim = $Crickers/AnimationPlayer
@onready var game_m = $"../gameM"
var coins = 0

func _ready():
	anim.play("Animation")


func _on_body_entered(body):
	if body.name == "Pler":
		var tween = create_tween()
		
		tween.tween_property(self, "position", position + Vector3(0, 20, 0), 0.3)
		tween.tween_property(self, "modulate:a", 0.0, 0.3)
		game_m._add_coin()
		
		tween.tween_callback(self.queue_free)

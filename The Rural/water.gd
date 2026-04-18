extends Area3D

@onready var pler = $"../../../Pler"
@onready var game_over: Control = $"../../../ui/gameOver"

func _on_body_entered(body):
	if body.name == "Pler":
		$"../../../BS".stop()
		SoundManager.play_lose()
		GameManager.coins = 0
		body.queue_free()
		game_over.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

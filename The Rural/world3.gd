extends Node3D

@onready var pause: Control = $ui/pause
var paused := false


func _physics_process(delta: float) -> void:
	const move := 0.1
	$Path3D/PathFollow3D.progress += move 
	$Path3D2/PathFollow3D.progress += move 
	$Path3D3/PathFollow3D.progress += move 
	$Path3D4/PathFollow3D.progress += move 
	$Path3D5/PathFollow3D.progress += move 
	$Path3D6/PathFollow3D.progress += move 
	$Path3D7/PathFollow3D.progress += move 
	$Path3D8/PathFollow3D.progress += move 

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		toggle_pause()

func toggle_pause():
	paused = !paused
	get_tree().paused = paused
	pause.visible = paused
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

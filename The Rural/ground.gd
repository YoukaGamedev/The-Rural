extends Node3D

@onready var pause: Control = $ui/pause

var paused := false
var base_speed := 0.1
var speed := 0.1

func _ready():
	pause.visible = false
	
	# ❌ HAPUS INI
	# GameManager.load_data()
	
	GameManager.level_changed.connect(on_level_changed)
	update_speed(GameManager.level)

func _physics_process(delta):
	if get_tree().paused:
		return
	
	$jalur/PathFollow3D.progress += speed
	$jalur2/PathFollow3D.progress += speed
	$jalur3/PathFollow3D.progress += speed
	$jalur4/PathFollow3D.progress += speed

func on_level_changed(level):
	update_speed(level)

func update_speed(level):
	speed = base_speed + (level * 0.02)

func _input(event):
	if event.is_action_pressed("Pause") and not event.is_echo():
		toggle_pause()

func toggle_pause():
	paused = !paused
	get_tree().paused = paused
	pause.visible = paused
	
	if paused:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

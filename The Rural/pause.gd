extends Control

var paused := false
var can_toggle := true
var in_tutorial := false # 🔥 state tambahan

@onready var how_to_play: Control = $"../HowToPlay"

func _ready() -> void:
	how_to_play.closed.connect(close_tutorial)
	process_mode = Node.PROCESS_MODE_ALWAYS # tetap jalan saat pause
	connect_buttons(self)
	visible = false
	how_to_play.visible = false

# =========================
# 🎮 INPUT (PAUSE)
# =========================
func _unhandled_input(event):
	if event.is_action_pressed("Pause") and can_toggle:
		
		# 🔥 kalau lagi di tutorial → keluar dulu
		if in_tutorial:
			close_tutorial()
		else:
			toggle_pause()

func toggle_pause():
	can_toggle = false
	
	paused = !paused
	get_tree().paused = paused
	visible = paused
	
	if paused:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	await get_tree().create_timer(0.2, true).timeout
	can_toggle = true

# =========================
# 🔊 CONNECT BUTTON
# =========================
func connect_buttons(node):
	for child in node.get_children():
		if child is Button:
			child.mouse_entered.connect(_on_button_hover)
			child.pressed.connect(_on_button_click)
		elif child is HSlider:
			child.value_changed.connect(_on_slider_change)
		elif child is CheckBox:
			child.toggled.connect(_on_button_click)
		
		connect_buttons(child)

# =========================
# 🔊 SOUND
# =========================
func _on_button_hover():
	SoundManager.play_hover()

func _on_button_click():
	SoundManager.play_click()

func _on_slider_change(value):
	SoundManager.play_hover()

# =========================
# 🎮 BUTTON
# =========================
func _on_quit_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://main.tscn")

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_resume_2_pressed() -> void:
	toggle_pause() # 🔥 biar konsisten pakai sistem yang sama

func _on_howtoplay_pressed():
	in_tutorial = true
	
	how_to_play.opened_from_pause = true
	
	visible = false
	how_to_play.visible = true
	
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func close_tutorial(from_pause := false):
	in_tutorial = false
	
	how_to_play.visible = false
	
	if from_pause:
		# 🔥 balik ke pause
		visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		# 🔥 lanjut game (tidak buka pause)
		get_tree().paused = false
		visible = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

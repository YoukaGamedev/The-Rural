extends Control

@onready var restart: Button = $Button
@onready var quit: Button = $Button2

func _ready():
	connect_buttons(self)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	# 🔥 disable tombol dulu
	restart.disabled = true
	quit.disabled = true
	restart.modulate.a = 0.5
	quit.modulate.a = 0.5
	
	# ⏳ tunggu 3 detik (tetap jalan walau pause)
	await get_tree().create_timer(3.0, true).timeout
	
	# 🔥 aktifkan tombol
	restart.disabled = false
	quit.disabled = false
	restart.modulate.a = 1
	quit.modulate.a = 1

func connect_buttons(node):
	for child in node.get_children():
		if child is Button:
			child.mouse_entered.connect(_on_button_hover)
			child.mouse_exited.connect(_on_button_hover)
			child.pressed.connect(_on_button_click)
		if child is HSlider:
			child.value_changed.connect(_on_slider_change)
		if child is CheckBox:
			child.toggled.connect(_on_button_click)
		connect_buttons(child)

func _on_button_hover():
	SoundManager.play_hover()

func _on_button_click():
	SoundManager.play_click()

func _on_slider_change(value):
	SoundManager.play_hover()

func _on_button_pressed():
	get_tree().reload_current_scene()

func _on_button_2_pressed():
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://main.tscn")

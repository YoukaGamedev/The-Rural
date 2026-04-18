extends Control

func _ready():
	connect_buttons(self)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	#process_mode = Node.PROCESS_MODE_ALWAYS
	
	modulate.a = 0
	
	var t = create_tween()
	t.tween_property(self, "modulate:a", 1, 0.3)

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

func _on_menu_pressed() -> void:
	get_tree().paused = false
	
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://main.tscn")

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_next_pressed() -> void:
	get_tree().paused = false
	
	GameManager.next_map()

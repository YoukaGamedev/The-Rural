extends VBoxContainer

var selected_resolution: Vector2i = Vector2i(1280, 720)

@onready var menu: Control = $"../../Menu"
@onready var settings: Control = $".."
@onready var camera1: Camera3D = $"../../../Camera3D"
@onready var camera2: Camera3D = $"../../../Camera3D2"

func _ready() -> void:
	connect_buttons(self)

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

func _on_back_pressed():
	camera1.make_current()
	settings.visible = false
	menu.visible = true

func _on_volume_value_changed(value):
	AudioServer.set_bus_volume_db(0,value/5)

func _on_mute_toggled(toggled_on):
	await get_tree().create_timer(0.1).timeout
	AudioServer.set_bus_mute(0,toggled_on)

func _on_reso_item_selected(index):
	match index:
		0:
			selected_resolution = Vector2i(1280, 720)
		1:
			selected_resolution = Vector2i(1300, 820)
		2:
			selected_resolution = Vector2i(1400, 940)

func _on_apply_pressed() -> void:
	SoundManager.play_click()
	
	DisplayServer.window_set_size(selected_resolution)

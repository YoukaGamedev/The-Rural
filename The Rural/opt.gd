extends VBoxContainer

var selected_mode := DisplayServer.WINDOW_MODE_FULLSCREEN
var bus_music := AudioServer.get_bus_index("Music")
var bus_sfx := AudioServer.get_bus_index("SFX")
var bus_ui := AudioServer.get_bus_index("UI")
var bus_ambient := AudioServer.get_bus_index("Ambient")

@onready var menu: Control = $"../../Menu"
@onready var settings: Control = $".."
@onready var camera1: Camera3D = $"../../../Camera3D"
@onready var camera2: Camera3D = $"../../../Camera3D2"

func _ready() -> void:
	connect_buttons(self)
	
	$Music/MusicSlider.value = 100
	$SFX/SFXSlider.value = 100
	$UI/UISlider.value = 100
	$Ambient/AmbientSlider.value = 100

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

func set_volume(bus, value):
	var normalized = value / 100.0
	
	if normalized <= 0:
		AudioServer.set_bus_volume_db(bus, -80) # mute total
	else:
		var db = linear_to_db(normalized)
		AudioServer.set_bus_volume_db(bus, db)

func _on_mute_toggled(toggled_on):
	await get_tree().create_timer(0.1).timeout
	AudioServer.set_bus_mute(0,toggled_on)

func _on_reso_item_selected(index):
	match index:
		0:
			selected_mode = DisplayServer.WINDOW_MODE_WINDOWED
		1:
			selected_mode = DisplayServer.WINDOW_MODE_MINIMIZED
		2:
			selected_mode = DisplayServer.WINDOW_MODE_MAXIMIZED
		3:
			selected_mode = DisplayServer.WINDOW_MODE_FULLSCREEN
		4:
			selected_mode = DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN

func _on_apply_pressed() -> void:
	SoundManager.play_click()
	
	DisplayServer.window_set_mode(selected_mode)

func _on_music_slider_value_changed(value: float) -> void:
	set_volume(bus_music, value)


func _on_sfx_slider_value_changed(value: float) -> void:
	set_volume(bus_sfx, value)


func _on_ui_slider_value_changed(value: float) -> void:
	set_volume(bus_ui, value)


func _on_ambient_slider_value_changed(value: float) -> void:
	set_volume(bus_ambient, value)

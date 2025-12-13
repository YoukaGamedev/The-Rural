extends VBoxContainer

@onready var settings: Control = $"../../Settings"
@onready var menu: Control = $".."
@onready var camera1: Camera3D = $"../../../Camera3D"
@onready var camera2: Camera3D = $"../../../Camera3D2"


func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	settings.visible = false
	menu.visible = true
	camera1.make_current()

func _on_quit_pressed():
	$"../../../Click".play()
	get_tree().quit()

func _on_option_pressed():
	$"../../../Click".play()
	camera2.make_current()
	settings.visible = true
	menu.visible = false

func _on_play_pressed():
	$"../../../Click".play()
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://world1.tscn")


func _on_play_mouse_entered() -> void:
	$"../../../mouseEnter".play()


func _on_option_mouse_entered() -> void:
	$"../../../mouseEnter".play()


func _on_quit_mouse_entered() -> void:
	$"../../../mouseEnter".play()

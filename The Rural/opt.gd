extends VBoxContainer

@onready var menu: Control = $"../../Menu"
@onready var settings: Control = $".."
@onready var camera1: Camera3D = $"../../../Camera3D"
@onready var camera2: Camera3D = $"../../../Camera3D2"

func _on_back_pressed():
	$"../../../Click".play()
	camera1.make_current()
	settings.visible = false
	menu.visible = true

func _on_volume_value_changed(value):
	AudioServer.set_bus_volume_db(0,value/5)

func _on_mute_toggled(toggled_on):
	$"../../../Click".play()
	AudioServer.set_bus_mute(0,toggled_on)

func _on_reso_item_selected(index):
	match index:
		0:
			DisplayServer.window_set_size(Vector2i(1400,940))
		1:
			DisplayServer.window_set_size(Vector2i(1300,820))
		2:
			DisplayServer.window_set_size(Vector2i(1280,720))


func _on_back_mouse_entered() -> void:
	$"../../../mouseEnter".play()

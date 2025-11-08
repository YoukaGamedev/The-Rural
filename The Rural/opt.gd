extends VBoxContainer

@export var menu:PackedScene


func _on_back_pressed():
	get_tree().change_scene_to_packed(menu)


func _on_volume_value_changed(value):
	AudioServer.set_bus_volume_db(0,value/5)

func _on_mute_toggled(toggled_on):
	AudioServer.set_bus_mute(0,toggled_on)

func _on_reso_item_selected(index):
	match index:
		0:
			DisplayServer.window_set_size(Vector2i(1400,940))
		1:
			DisplayServer.window_set_size(Vector2i(1300,820))
		2:
			DisplayServer.window_set_size(Vector2i(1280,720))
	
	
	

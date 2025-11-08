extends VBoxContainer


func _on_volume_value_changed(value):
	AudioServer.set_bus_volume_db(0,value/5)


func _on_mute_toggled(toggled_on):
	AudioServer.set_bus_mute(0,toggled_on)


func _on_reso_item_selected(index):
	match index:
		0:
			DisplayServer.window_set_size(Vector2i(1400,840))
		1:
			DisplayServer.window_set_size(Vector2i(1300,800))
		2:
			DisplayServer.window_set_size(Vector2i(1200,720))


func _on_back_pressed():
	get_tree().change_scene_to_file("res://pause.tscn")

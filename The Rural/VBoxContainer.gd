extends VBoxContainer

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_quit_pressed():
	get_tree().quit()


func _on_option_pressed():
	get_tree().change_scene_to_file("res://Option.tscn")
	


func _on_play_pressed():
	get_tree().change_scene_to_file("res://lvle.tscn")

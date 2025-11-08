extends Control

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed():
	get_tree().change_scene_to_file("res://loading.tscn")
	


func _on_button_2_pressed():
	get_tree().change_scene_to_file("res://main.tscn")

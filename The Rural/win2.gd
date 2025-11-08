extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _on_button_pressed():
	get_tree().change_scene_to_file("res://loading3.tscn")


func _on_button_2_pressed():
	get_tree().change_scene_to_file("res://loading2.tscn")


func _on_button_3_pressed():
	get_tree().change_scene_to_file("res://main.tscn")

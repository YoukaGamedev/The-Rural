extends Control

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_button_pressed():
	$MixkitSelectClick1109.play()
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://world1.tscn")

func _on_button_2_pressed():
	$MixkitSelectClick1109.play()
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://main.tscn")


func _on_button_mouse_entered() -> void:
	$MixkitModernTechnologySelect3124.play()


func _on_button_2_mouse_entered() -> void:
	$MixkitModernTechnologySelect3124.play()

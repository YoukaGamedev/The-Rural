extends VBoxContainer

@export var menu:PackedScene

func _on_lvl_1_pressed():
	var loading = load("res://loading.tscn")
	get_tree().change_scene_to_packed(loading)


func _on_lvl_2_pressed():
	var loading2 = load("res://loading2.tscn")
	get_tree().change_scene_to_packed(loading2)


func _on_back_button_up():
	get_tree().change_scene_to_packed(menu)


func _on_lvl_3_pressed():
	var loading3 = load("res://loading3.tscn")
	get_tree().change_scene_to_packed(loading3)

extends Control

@export var menu: PackedScene

func _on_quit_pressed():
	$MixkitSelectClick1109.play()
	get_tree().paused = false
	get_tree().change_scene_to_packed(menu)


func _on_restart_pressed() -> void:
	$MixkitSelectClick1109.play()
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_resume_2_pressed() -> void:
	$MixkitModernTechnologySelect3124.play()
	get_tree().paused = false
	visible = false # Sembunyikan, bukan hapus


func _on_quit_mouse_entered() -> void:
	$MixkitModernTechnologySelect3124.play()


func _on_restart_mouse_entered() -> void:
	$MixkitModernTechnologySelect3124.play()


func _on_resume_2_mouse_entered() -> void:
	$MixkitModernTechnologySelect3124.play()

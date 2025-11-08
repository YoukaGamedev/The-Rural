extends Control

@export var menu: PackedScene

func _on_quit_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_packed(menu)


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_resume_2_pressed() -> void:
	get_tree().paused = false
	visible = false # Sembunyikan, bukan hapus

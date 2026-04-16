extends Control

@onready var video: VideoStreamPlayer = $VideoStreamPlayer

func _ready():
	video.play()
	
	# Tunggu sampai video selesai
	video.finished.connect(_on_video_finished)

func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://main.tscn")

func _on_video_finished():
	get_tree().change_scene_to_file("res://main.tscn")

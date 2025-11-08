extends Control

var progress = [0.0] # Pastikan progress memiliki elemen default
var scene_path = "res://world.tscn"
var scene_load_status = 0

func _ready():
	ResourceLoader.load_threaded_request(scene_path)

func _process(delta):
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_path, progress)
	
	if progress.size() > 0:
		$count.text = str(floor(progress[0] * 100)) + "%"
	
	if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
		var new_scene = ResourceLoader.load_threaded_get(scene_path)
		if new_scene:
			get_tree().change_scene_to_packed(new_scene)

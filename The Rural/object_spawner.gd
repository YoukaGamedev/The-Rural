extends Node3D

@export var spawn_scene: PackedScene
@export var min_spawn_delay := 1.0
@export var max_spawn_delay := 3.0
@export var auto_spawn := true
@export var spawn_scale := Vector3(0.4, 0.4, 0.4)

var free_points: Array[Marker3D] = []
var used_points: Dictionary = {} # marker : object

var timer := 0.0
var next_spawn_time := 1.0
var current_object = null

func _ready():
	randomize()
	
	for child in $SpawnPoints.get_children():
		if child is Marker3D:
			free_points.append(child)
	
	_set_next_spawn_time()

func _process(delta):
	if not auto_spawn:
		return
	
	# 🔥 kalau masih ada object, jangan spawn
	if current_object != null:
		return
	
	timer += delta
	if timer >= next_spawn_time:
		timer = 0.0
		spawn_object()
		_set_next_spawn_time()

func spawn_object():
	if spawn_scene == null:
		return
	
	if current_object != null:
		return
	
	if free_points.is_empty():
		return
	
	var point = free_points.pick_random()
	free_points.erase(point)
	
	var obj = spawn_scene.instantiate()
	obj.global_position = point.global_position
	obj.scale = spawn_scale
	
	obj.spawn_point = point
	obj.spawner = self
	
	get_tree().current_scene.add_child(obj)
	
	used_points[point] = obj
	current_object = obj # 🔥 simpan object aktif

func release_point(point: Marker3D):
	if used_points.has(point):
		var obj = used_points[point]
		
		if obj == current_object:
			current_object = null
		
		used_points.erase(point)
		free_points.append(point)
		
		timer = 0 # reset timer biar nunggu lagi

func _set_next_spawn_time():
	next_spawn_time = randf_range(min_spawn_delay, max_spawn_delay)

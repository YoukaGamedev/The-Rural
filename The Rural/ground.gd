extends Node3D

@onready var win = $ui/WinScreen
@onready var tutorial = $ui/HowToPlay
@onready var npc: Area3D = $jalur/PathFollow3D/npc
@onready var npc1: Area3D = $jalur2/PathFollow3D/npc
@onready var npc2: Area3D = $jalur3/PathFollow3D/npc
@onready var npc3: Area3D = $jalur4/PathFollow3D/npc

const scriptnpc = preload("uid://co7mixpex8wqq")
const NPC_LIST = [
	preload("uid://w4wtwsxlb34l"), # BOY
	preload("uid://c0bf3ogfgfqfo"), # GRANDPA
	preload("uid://deg3aay573jj5"), # GIRL
	preload("uid://cqid72tr1wx6n"), # BUILDER
	preload("uid://xbskvrjf021o"), # FARMER
	preload("uid://b4e438lnkrls8"), # FORMAL_GUY
	preload("uid://bdvcsfy03rp24"), # PROF
	preload("uid://m2u2khc0fpjl")  # SAD_WOMAN
]

var base_speed := 0.05
var speed := 0.05

func _ready():
	GameManager.win_triggered.connect(show_win)
	GameManager.level_changed.connect(on_level_changed)
	update_speed(GameManager.level)
	
	randomize()

	spawn_all_npc()
	
	if GameManager.level == 1 and not GameManager.has_seen_tutorial:
		get_tree().paused = true
		tutorial.visible = true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _physics_process(delta):
	if get_tree().paused:
		return
	
	$jalur/PathFollow3D.progress += speed
	$jalur2/PathFollow3D.progress += speed
	$jalur3/PathFollow3D.progress += speed
	$jalur4/PathFollow3D.progress += speed

func spawn_random_npc(path_follow: Node3D):
	for child in path_follow.get_children():
		child.queue_free()

	var npc_scene = NPC_LIST.pick_random()
	var new_npc = npc_scene.instantiate()
	
	new_npc.scale = Vector3(0.4, 0.4, 0.4) # ukuran kecil
	new_npc.rotation_degrees = Vector3(0, 180, 0) # rotasi 90 derajat (hadap samp
	new_npc.position.y += 0.5  # ubah angka ini sesuai kebutuhan
	
	new_npc.set_script(scriptnpc)

	path_follow.add_child(new_npc)

func spawn_all_npc():
	spawn_random_npc($jalur/PathFollow3D)
	spawn_random_npc($jalur2/PathFollow3D)
	spawn_random_npc($jalur3/PathFollow3D)
	spawn_random_npc($jalur4/PathFollow3D)

func show_win():
	win.visible = true
	SoundManager.play_win()
	await get_tree().create_timer(0.3).timeout
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func on_level_changed(level):
	update_speed(level)
	spawn_all_npc()

func update_speed(level):
	speed = base_speed + (level * 0.01)

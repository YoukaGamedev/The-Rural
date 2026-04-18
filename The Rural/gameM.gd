extends Node

signal win_triggered

# ===== DATA =====
var coins := 0
var level := 1
var target_coins := 3
var current_map := 0
var high_level := 1
var has_seen_tutorial := false
var save_path := "user://save.dat"

const MAPS := [
	"res://world1.tscn",
	"res://world2.tscn",
	"res://world3.tscn"
]

# ===== SIGNAL =====
signal coins_changed(value)
signal level_changed(level)
signal map_changed(map_index)
signal highlevel_changed(value)

# ===== READY =====
func _ready():
	load_data()

# ===== COIN =====
func add_coin(amount := 1):
	coins += amount
	emit_signal("coins_changed", coins)

	if coins >= target_coins:
		level_up()

# ===== LEVEL =====
func level_up():
	level += 1
	coins = 0
	target_coins += 3
	
	emit_signal("level_changed", level)
	emit_signal("coins_changed", coins)
	
	if level > high_level:
		high_level = level
		emit_signal("highlevel_changed", high_level)
		save_data()
	
	emit_signal("win_triggered") # 🔥 GANTI INI

# ===== MAP =====
func next_map():
	current_map = (current_map + 1) % MAPS.size()
	emit_signal("map_changed", current_map)
	
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene(MAPS[current_map])

func show_win():
	var win = $ui/WinScreen
	win.visible = true
	
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

# ===== SAVE =====
func save_data():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var({
		"high_level": high_level
	})

# ===== LOAD =====
func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = file.get_var()
		
		high_level = data.get("high_level", 1)

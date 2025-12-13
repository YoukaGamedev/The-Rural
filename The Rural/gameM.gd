extends Node

# ===== DATA =====
var coins := 0
var level := 1
var target_coins := 5
var current_map := 0

const MAPS := [
	"res://world1.tscn",
	"res://world2.tscn",
	"res://world3.tscn"
]

# ===== SIGNAL =====
signal coins_changed(value)
signal level_changed(level)
signal map_changed(map_index)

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
	target_coins += 3 # semakin naik, makin susah
	
	emit_signal("level_changed", level)
	emit_signal("coins_changed", coins)
	
	next_map()

# ===== MAP =====
func next_map():
	current_map = (current_map + 1) % MAPS.size()
	emit_signal("map_changed", current_map)
	
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene(MAPS[current_map])

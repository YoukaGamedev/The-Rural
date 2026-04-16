extends VBoxContainer

@onready var settings: Control = $"../../Settings"
@onready var menu: Control = $".."
@onready var credit: Control = $"../../Credit"
@onready var leader_boards: Control = $"../../LeaderBoards"
@onready var camera1: Camera3D = $"../../../Camera3D"
@onready var camera2: Camera3D = $"../../../Camera3D2"
@onready var version: Label = $"../Version"


func _ready():
	connect_buttons(self)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	camera1.make_current()
	
	var ver = ProjectSettings.get_setting("application/config/version", "1.0.0")
	version.text = "Version " + str(ver)

func connect_buttons(node):
	for child in node.get_children():
		if child is Button:
			child.mouse_entered.connect(_on_button_hover)
			child.mouse_exited.connect(_on_button_hover)
			child.pressed.connect(_on_button_click)
		
		connect_buttons(child)

func _on_button_hover():
	SoundManager.play_hover()

func _on_button_click():
	SoundManager.play_click()

func switch_menu(from: Control, to: Control, direction := "right"):
	var w = get_viewport_rect().size.x
	
	var offset = w
	if direction == "left":
		offset = -w
	
	# posisi awal target
	to.position = Vector2(offset, 0)
	to.visible = true
	
	var t = create_tween()
	t.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	
	# menu lama keluar
	t.tween_property(from, "position:x", -offset, 0.2)
	
	# menu baru masuk
	t.parallel().tween_property(to, "position:x", 0, 0.4)
	
	await t.finished
	from.visible = false

func _on_quit_pressed():
	await get_tree().create_timer(0.3).timeout
	get_tree().quit()

func _on_option_pressed():
	camera2.make_current()
	await switch_menu(menu, settings, "right")

func _on_play_pressed():
	get_tree().change_scene_to_file("res://loading.tscn")
	LoadingManager.load_scene("res://world1.tscn")

func _on_back_to_menu_pressed() -> void:
	camera1.make_current()
	await switch_menu(credit, menu, "left")

func _on_back_pressed() -> void:
	camera1.make_current()
	await switch_menu(settings, menu, "left")

func _on_back_to_menu2_pressed() -> void:
	camera1.make_current()
	await switch_menu(leader_boards, menu, "left")

func _on_leader_boards_pressed() -> void:
	await switch_menu(menu, leader_boards, "right")

func _on_credit_pressed() -> void:
	await switch_menu(menu, credit, "right")

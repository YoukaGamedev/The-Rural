extends Control

signal closed(from_pause)

@onready var pages = $Panel/Preview.get_children()
var current_index := 0
var opened_from_pause := false

func _ready():
	connect_buttons(self)
	show_page(0)
	visible = false

func connect_buttons(node):
	for child in node.get_children():
		if child is Button:
			child.mouse_entered.connect(_on_button_hover)
			child.pressed.connect(_on_button_click)
		elif child is HSlider:
			child.value_changed.connect(_on_slider_change)
		elif child is CheckBox:
			child.toggled.connect(_on_button_click)
		
		connect_buttons(child)

func _on_button_hover():
	SoundManager.play_hover()

func _on_button_click():
	SoundManager.play_click()

func _on_slider_change(value):
	SoundManager.play_hover()

# =========================
# 📄 PAGE SYSTEM
# =========================
func show_page(index):
	var t = create_tween()
	for i in range(pages.size()):
		if i == index:
			pages[i].visible = true
			pages[i].modulate.a = 0
			t.tween_property(pages[i], "modulate:a", 1, 0.3)
		else:
			pages[i].visible = false

func next_page():
	if current_index < pages.size() - 1:
		current_index += 1
		show_page(current_index)

func prev_page():
	if current_index > 0:
		current_index -= 1
		show_page(current_index)

# =========================
# ❌ CLOSE (FIXED)
# =========================
func close():
	visible = false
	
	GameManager.has_seen_tutorial = true
	
	emit_signal("closed", opened_from_pause)

func _on_next_pressed():
	next_page()

func _on_prev_pressed():
	prev_page()

func _on_close_pressed():
	close()

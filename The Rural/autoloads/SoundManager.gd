extends Node

@onready var click: AudioStreamPlayer = $Click
@onready var hover: AudioStreamPlayer = $mouseEnter
@onready var win: AudioStreamPlayer = $Win
@onready var lose: AudioStreamPlayer = $Lose

func _ready():
	# pastikan masuk ke bus UI
	click.bus = "UI"
	hover.bus = "UI"
	win.bus = "SFX"
	lose.bus = "SFX"

func play_click():
	if click:
		click.play()

func play_hover():
	if hover:
		hover.play()

func play_win():
	if hover:
		win.play()

func play_lose():
	if hover:
		lose.play()

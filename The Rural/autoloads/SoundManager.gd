extends Node

@onready var click = $Click
@onready var hover = $mouseEnter

func play_click():
	click.play()

func play_hover():
	hover.play()

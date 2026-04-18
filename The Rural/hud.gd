extends Control

@onready var coin_label: Label = $ColorRect4/coinS
@onready var level_label: Label = $Level

func _ready():
	GameManager.coins_changed.connect(update_coin)
	GameManager.level_changed.connect(update_level)

	update_coin(GameManager.coins)
	update_level(GameManager.level)

func update_coin(value):
	coin_label.text = str(value) + " / " + str(GameManager.target_coins)

func update_level(value):
	level_label.text = "Level " + str(value)

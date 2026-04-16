extends Control

@onready var level: Label = $Level

func _ready():
	GameManager.load_data() # load sekali
	
	update_ui()
	
	# auto update kalau berubah
	GameManager.highlevel_changed.connect(update_ui)

func update_ui(_value = 0):
	level.text = "HIGH LEVEL : " + str(GameManager.high_level)
	
	var t = create_tween()
	t.tween_property(level, "scale", Vector2(1.2,1.2), 0.15)
	t.tween_property(level, "scale", Vector2(1,1), 0.15)

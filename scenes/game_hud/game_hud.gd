extends Control

@onready var level_label: Label = $ColorRect/MarginContainer/HBoxContainer/LevelLabel


func _ready() -> void:
	level_label.text = "LV : %02d" % (GameManager.current_level + 1)
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		GameManager.load_main()
	if event.is_action_pressed("reload"):
		GameManager.reload_current_level()
	if event.is_action_pressed("next"):
		GameManager.load_next_level()	
	

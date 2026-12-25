extends Control


func _ready() -> void:
	get_tree().paused = false
	ScoreManager.reset_score()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		GameManager.load_next_level()

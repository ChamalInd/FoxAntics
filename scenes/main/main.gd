extends Control

@onready var score_groups: GridContainer = $MarginContainer/ScoreGroups
const LABEL_PURPLE_24 = preload("uid://dt770cfrlgya6")


func _ready() -> void:
	get_tree().paused = false
	add_highscores()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump"):
		GameManager.load_next_level()


func add_highscores() -> void:
	for i in range(ScoreManager.high_scores.scores.size()):
		var lbl: Label = Label.new()
		lbl.text = "%02d. %04d" % [
			(i + 1),
			ScoreManager.high_scores.scores[i]
		]
		lbl.label_settings = LABEL_PURPLE_24
		score_groups.add_child(lbl)

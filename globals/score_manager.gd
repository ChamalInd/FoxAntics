extends Node

signal score_changed

var current_run_score: int = 0


func _ready() -> void:
	SignalHub.scored.connect(on_scored)
	

func on_scored(points: int) -> void:
	current_run_score += points
	score_changed.emit()


func reset_score() -> void:
	current_run_score = 0

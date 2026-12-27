class_name ScoreEffect
extends Node2D

@onready var label: Label = $Label

var score: int = 0

func setup(s: int) -> void:
	score = s
	

func _ready() -> void:
	label.text = "%02d" % score

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	queue_free()

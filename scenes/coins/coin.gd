class_name Coin
extends Area2D

@onready var sound: AudioStreamPlayer2D = $Sound

@export var points: int = 20

const GROUP_NAME: String = "coin"


func _enter_tree() -> void:
	add_to_group(GROUP_NAME)	


func _on_body_entered(body: Node2D) -> void:
	if body is not Player: return
	hide()
	sound.play()
	SignalHub.emit_coin_collected()
	SignalHub.emit_scored(points)
	SignalHub.emit_spawn_score_effect(global_position, points)


func _on_sound_finished() -> void:
	queue_free()

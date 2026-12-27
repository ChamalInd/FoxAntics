class_name StompBox
extends Area2D

@export var explosion_scene: PackedScene
@export var pickup_scene: PackedScene
@export var points: int = 5

var hit: bool = false

var is_hit: bool:
	get: return hit
	
signal stompped
	

func trigger() -> void:
	if hit: return
	hit = true
	stompped.emit()
	SignalHub.emit_scored(points)
	SignalHub.emit_spawn_score_effect(global_position, points)
	if pickup_scene:
		SignalHub.emit_spawn_scene(global_position, pickup_scene)
	if explosion_scene:
		SignalHub.emit_spawn_scene(global_position, explosion_scene)
	
	

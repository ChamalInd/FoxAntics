class_name StompBox
extends Area2D

@export var explosion_scene: PackedScene

var hit: bool = false

var is_hit: bool:
	get: return hit
	
signal stompped
	

func trigger() -> void:
	if hit: return
	hit = true
	stompped.emit()
	if explosion_scene:
		SignalHub.emit_spawn_scene(global_position, explosion_scene)
	

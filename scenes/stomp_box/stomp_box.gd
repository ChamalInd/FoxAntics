class_name StompBox
extends Area2D

var hit: bool = false

var is_hit: bool:
	get: return hit
	

func trigger() -> void:
	if hit: return
	hit = true

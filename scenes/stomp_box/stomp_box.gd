class_name StompBox
extends Area2D

var hit: bool = false

var is_hit: bool:
	get: return hit
	
signal stompped
	

func trigger() -> void:
	if hit: return
	hit = true
	stompped.emit()

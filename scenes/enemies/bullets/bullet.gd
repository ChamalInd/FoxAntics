class_name Bullet
extends Area2D

var velocity: Vector2 = Vector2.ZERO


func setup(vel: Vector2, start_pos: Vector2) -> void:
	velocity = vel
	global_position = start_pos
	

func _physics_process(delta: float) -> void:
	position += velocity * delta


func _on_area_entered(_area: Area2D) -> void:
	queue_free()

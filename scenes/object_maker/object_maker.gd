extends Node

const SCORE_EFFECT = preload("res://scenes/score_effect/score_effect.tscn")

func _ready() -> void:
	SignalHub.spawn_scene.connect(instentiate_scene)
	SignalHub.spawn_bullet.connect(instentiate_bullet)
	SignalHub.spawn_score_effect.connect(instentiate_score_effect)


func instentiate_scene(position: Vector2, scene: PackedScene) -> void:
	if !scene: return
	
	var new_scene = scene.instantiate()
	
	if new_scene is Node2D:
		new_scene.global_position = position
	add_child.call_deferred(new_scene)


func instentiate_score_effect(position: Vector2, points: int) -> void:
	var new_scene = SCORE_EFFECT.instantiate()
	
	if new_scene is ScoreEffect:
		new_scene.global_position = position
		new_scene.setup(points)
	add_child.call_deferred(new_scene)


func instentiate_bullet(start_pos: Vector2, scene: PackedScene, velocity: Vector2) -> void:
	if !scene: return
	
	var bullet: Bullet = scene.instantiate()
	bullet.setup(velocity, start_pos)
	add_child.call_deferred(bullet)

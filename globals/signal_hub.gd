extends Node

signal spawn_score_effect(position: Vector2, points: int)
signal spawn_scene(position: Vector2, scene: PackedScene)
signal spawn_bullet(start_pos: Vector2, scene: PackedScene, velocity: Vector2)
signal coin_collected
signal level_completed
signal enemy_killed
signal scored(points: int)
signal died(lives: int)


func emit_spawn_scene(position: Vector2, scene: PackedScene) -> void:
	spawn_scene.emit(position, scene)


func emit_spawn_score_effect(position: Vector2, points: int) -> void:
	spawn_score_effect.emit(position, points)


func emit_spawn_bullet(start_pos: Vector2, scene: PackedScene, velocity: Vector2) -> void:
	spawn_bullet.emit(start_pos, scene, velocity)


func emit_coin_collected() -> void:
	coin_collected.emit()


func emit_level_completed() -> void:
	level_completed.emit()
	

func emit_enemy_killed() -> void:
	enemy_killed.emit()


func emit_scored(points: int) -> void:
	scored.emit(points)


func emit_died(lives: int) -> void:
	died.emit(lives)

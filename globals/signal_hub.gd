extends Node

signal spawn_scene(position: Vector2, scene: PackedScene)
signal spawn_bullet(start_pos: Vector2, scene: PackedScene, velocity: Vector2)
signal coin_collected


func emit_spawn_scene(position: Vector2, scene: PackedScene) -> void:
	spawn_scene.emit(position, scene)


func emit_spawn_bullet(start_pos: Vector2, scene: PackedScene, velocity: Vector2) -> void:
	spawn_bullet.emit(start_pos, scene, velocity)


func emit_coin_collected() -> void:
	coin_collected.emit()

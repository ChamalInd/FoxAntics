extends Node


func _ready() -> void:
	SignalHub.spawn_scene.connect(instentiate_scene)
	SignalHub.spawn_bullet.connect(instentiate_bullet)


func instentiate_scene(position: Vector2, scene: PackedScene) -> void:
	if !scene: return
	
	var new_scene = scene.instantiate()
	
	if new_scene is Node2D:
		new_scene.global_position = position
	add_child.call_deferred(new_scene)


func instentiate_bullet(start_pos: Vector2, scene: PackedScene, velocity: Vector2) -> void:
	if !scene: return
	
	var bullet: Bullet = scene.instantiate()
	bullet.setup(velocity, start_pos)
	add_child.call_deferred(bullet)

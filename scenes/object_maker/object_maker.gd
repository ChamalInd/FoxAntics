extends Node


func _ready() -> void:
	SignalHub.spawn_scene.connect(instentiate_scene)


func instentiate_scene(position: Vector2, scene: PackedScene) -> void:
	if !scene: return
	
	var new_scene = scene.instantiate()
	
	if new_scene is Node2D:
		new_scene.global_position = position
	add_child.call_deferred(new_scene)

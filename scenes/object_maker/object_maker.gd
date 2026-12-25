extends Node


func _ready() -> void:
	SignalHub.spawn_scene.connect(instentiate_scene)


func instentiate_scene(position: Vector2, scene: PackedScene) -> void:
	var new_scene = scene.instantiate()
	new_scene.position = position
	add_child(new_scene)

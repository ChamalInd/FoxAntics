@tool
extends Node2D

@export var offset: Vector2 = Vector2(0, -200):
	set(value):
		offset = value
		start_tween()
@export var duration: float = 4.0:
	set(value):
		duration = value
		start_tween()

@onready var anim: AnimatableBody2D = $AnimatableBody2D

var tween: Tween

func _ready() -> void:
	start_tween()


func start_tween() -> void:
	if !is_node_ready(): return
	if tween: tween.kill()
	
	tween = create_tween()
	tween.set_loops()
	tween.tween_property(anim, "position", offset, duration / 2)
	tween.tween_property(anim, "position", Vector2.ZERO, duration / 2)

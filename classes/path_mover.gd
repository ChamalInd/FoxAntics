@tool
extends PathFollow2D

@export var speed: float = 50.0
@export var ping_pong: bool = false

var direction: int = 1


func _ready() -> void:
	if !ping_pong: return
	loop = false


func _physics_process(delta: float) -> void:
	if not Engine.is_editor_hint():
		progress += speed * delta * direction
	
	if !ping_pong: return
	
	if progress_ratio > 0.99 and direction == 1:
		direction = -1
	if progress_ratio < 0.01 and direction == -1:
		direction = 1

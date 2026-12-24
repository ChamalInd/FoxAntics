class_name Snail
extends CharacterBody2D

@export var gravity: float = 800.0
@export var speed: float = 30.0

@onready var wall_ray: RayCast2D = $WallRay
@onready var floor_ray: RayCast2D = $FloorRay
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var direction: int = -1

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	do_walk(delta)
	move_and_slide()
	

func flip_sprite() -> void:
	animated_sprite_2d.flip_h = direction == 1
	

func flip_raycast() -> void:	
	wall_ray.target_position.x *= -1
	floor_ray.position.x *= -1
	

func do_walk(delta: float) -> void:
	if not floor_ray.is_colliding() or wall_ray.is_colliding():
		direction = -direction
		flip_raycast()
		flip_sprite()
	velocity.x = direction * speed

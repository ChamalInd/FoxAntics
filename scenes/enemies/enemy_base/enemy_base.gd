class_name EnemyBase
extends CharacterBody2D


@export var gravity: float = 800.0
@export var speed: float = 30.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var wall_ray: RayCast2D = $WallRay
@onready var floor_ray: RayCast2D = $FloorRay
@onready var hit_area: Area2D = $HitArea
@onready var timer: Timer = $Timer

const GROUP_NAME: String = "enemy"


var direction: int = -1
var hit: bool = false


func _enter_tree() -> void:
	add_to_group(GROUP_NAME)


func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	_update_behaviour(delta)
	move_and_slide()


func _apply_gravity(delta: float) -> void:
	velocity.y += gravity * delta
	

func _update_behaviour(_delta: float) -> void:
	pass
	

func on_stompped() -> void:
	if hit: return
	set_physics_process.call_deferred(false)
	hit_area.set_monitorable.call_deferred(false)
	animated_sprite_2d.play("hit")
	hit = true
	SignalHub.emit_enemy_killed()
	

func flip_sprite() -> void:
	animated_sprite_2d.flip_h = direction == 1
	

func _flip_raycast() -> void:	
	wall_ray.target_position.x *= -1
	floor_ray.position.x *= -1
	

func do_walk() -> void:
	if not floor_ray.is_colliding() or wall_ray.is_colliding():
		direction = -direction
		_flip_raycast()
		flip_sprite()
	velocity.x = direction * speed


func _on_animation_finished() -> void:
	if animated_sprite_2d.animation == "hit":
		queue_free()


func _on_timer_timeout() -> void:
	pass

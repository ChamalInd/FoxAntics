class_name Player
extends CharacterBody2D

@onready var jump_effect: AudioStreamPlayer2D = $JumpEffect
@onready var hurt_sound: AudioStreamPlayer2D = $HurtSound
@onready var landing_sound: AudioStreamPlayer2D = $LandingSound
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var camera_2d: PlayerCam = $Camera2D
@onready var hurt_timer: Timer = $HurtTimer

@export var camera_left: int = -10000000
@export var camera_top: int = -10000000
@export var camera_right: int = 10000000
@export var camera_bottom: int = 1000000
@export var starting_lives: int = 2

const GROUP_NAME: String = "player"

const GRAVITY: float = 690.0
const RUN_SPEED: float = 100.0
const MAX_FALL_SPEED: float = 300.0
const JUMP_SPEED: float = -280.0
const STOMP_SPEED: float = -200.0
const FLASH_COUNT: int = 6
const FLASH_DURATION: float = 0.2
const HURT_VELOCITY: Vector2 = Vector2(0.0, -170.0)

var is_still: bool:
	get: return is_zero_approx(velocity.x)
	
var is_falling: bool:
	get: return velocity.y > 0

var on_floor: bool:
	get: return is_on_floor()

var when_hurt: bool:
	get: return is_hurt


var lives: int = 0
var is_hurt: bool = false
var is_jumped: bool = false
var was_on_floor: bool = true
var start_position: Vector2
var is_invincible: bool = false
var invincible_tween: Tween
var damage_areas: Array[Area2D]


func _ready() -> void:
	lives = starting_lives
	start_position = position
	set_camera_limits()
	await get_tree().process_frame
	SignalHub.emit_died(lives)
	
	
func _enter_tree() -> void:
	add_to_group(GROUP_NAME)
	

func set_camera_limits() -> void:
	camera_2d.limit_left = camera_left
	camera_2d.limit_top = camera_top
	camera_2d.limit_right = camera_right
	camera_2d.limit_bottom = camera_bottom
	

func _physics_process(delta: float) -> void:
	velocity.y += GRAVITY * delta
	handle_movement()
	flip_sprite()
	move_and_slide()
	check_on_floor()
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("jump")and is_on_floor():
		is_jumped = true
	

func handle_movement() -> void:
	if is_hurt: return
	
	velocity.x = Input.get_axis("left", "right") * RUN_SPEED
	
	if is_jumped and is_on_floor():
		jump_effect.play()
		velocity.y = JUMP_SPEED
		is_jumped = false
	
	velocity.y = minf(velocity.y, MAX_FALL_SPEED)


func reduce_lives() -> void:
	lives -= 1
	SignalHub.emit_died(lives)
	

func check_on_floor() -> void:
	if !was_on_floor and is_on_floor():
		landing_sound.play()
	was_on_floor = is_on_floor()
	
	
func flip_sprite() -> void:
	if is_zero_approx(velocity.x): return
	sprite_2d.flip_h = velocity.x < 0
	

func fell_off() -> void:
	position = start_position
	set_position.call_deferred(start_position)
	reduce_lives()


func go_invincible() -> void:
	if is_invincible: return
	is_invincible = true
	
	if (invincible_tween and invincible_tween.is_running()):
		invincible_tween.kill()
	
	invincible_tween = create_tween()
	invincible_tween.set_loops(FLASH_COUNT)
	invincible_tween.tween_property(sprite_2d, "modulate", Color.TRANSPARENT, FLASH_DURATION)
	invincible_tween.tween_property(sprite_2d, "modulate", Color.WHITE, FLASH_DURATION)
	invincible_tween.finished.connect(invincible_finished)
	
	
func invincible_finished() -> void:
	is_invincible = false
	if damage_areas.size() > 0:
		apply_hit.call_deferred()
	

func apply_hurt_jump() -> void:
	if is_hurt: return
	is_hurt = true
	camera_2d.hit()
	velocity = HURT_VELOCITY
	hurt_sound.play()
	hurt_timer.start()


func apply_hit() -> void:
	if is_invincible: return
	reduce_lives()
	apply_hurt_jump()
	go_invincible()

func apply_stomp() -> void:
	velocity.y = STOMP_SPEED

func apply_trampoline(bounce_velocity: Vector2) -> void:
	velocity = bounce_velocity


func _on_hit_area_entered(area: Area2D) -> void:
	apply_hit.call_deferred()
	if area not in damage_areas:
		damage_areas.append(area)
		
		
func _on_hit_area_area_exited(area: Area2D) -> void:
	damage_areas.erase(area)

func _on_hurt_timer_timeout() -> void:
	is_hurt = false


func _on_stomp_area_entered(area: Area2D) -> void:
	if velocity.y < 0.0 or is_hurt: return
	
	if area is StompBox and not area.is_hit:
		apply_stomp.call_deferred()
		area.trigger()
	
	if area is Trampoline and not area.bouncing:
		apply_trampoline.call_deferred(area.bounce_velocity)
		area.bounce()

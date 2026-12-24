class_name Player
extends CharacterBody2D

@onready var jump_effect: AudioStreamPlayer2D = $JumpEffect
@onready var landing_sound: AudioStreamPlayer2D = $LandingSound
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var camera_2d: Camera2D = $Camera2D

@export var camera_left: int = -10000000
@export var camera_top: int = -10000000
@export var camera_right: int = 10000000
@export var camera_bottom: int = 10000000

const GRAVITY: float = 690.0
const RUN_SPEED: float = 100.0
const JUMP_SPEED: float = -280.0

var is_jumped: bool = false
var was_on_floor: bool = true

var start_position: Vector2


func _ready() -> void:
	start_position = position
	set_camera_limits()
	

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
	velocity.x = Input.get_axis("left", "right") * RUN_SPEED
	
	if is_jumped and is_on_floor():
		jump_effect.play()
		velocity.y = JUMP_SPEED
		is_jumped = false
	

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

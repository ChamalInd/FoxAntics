class_name Player
extends CharacterBody2D

@onready var jump_effect: AudioStreamPlayer2D = $JumpEffect
@onready var landing_sound: AudioStreamPlayer2D = $LandingSound
@onready var sprite_2d: Sprite2D = $Sprite2D

const GRAVITY: float = 690.0
const RUN_SPEED: float = 100.0
const JUMP_SPEED: float = -280.0

var is_jumped: bool = false
var was_on_floor: bool = true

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
	if velocity.x == 0: return
	sprite_2d.flip_h = velocity.x < 0

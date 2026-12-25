extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var timer: Timer = $Timer
@onready var muzzle: Marker2D = $Muzzle
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var sound: AudioStreamPlayer2D = $Sound

@export var bullet_scene: PackedScene
@export var bullet_speed: float = 80.0
@export var shoot_time: float = 3.0

var player_ref: Player

func _ready() -> void:
	player_ref = get_tree().get_first_node_in_group(Player.GROUP_NAME)
	if !player_ref:
		push_error("NO Player found by PLANT")
		queue_free()
		return
		
	
func _process(_delta: float) -> void:
	var flip: bool = player_ref.global_position.x > global_position.x
	
	if flip != sprite_2d.flip_h:
		sprite_2d.flip_h = flip
		muzzle.position.x *= -1
	
	
func shoot_bullet() -> void:
	if !bullet_scene: return
	
	var dir: Vector2 = muzzle.global_position.direction_to(player_ref.global_position)
	sound.play()
	SignalHub.emit_spawn_bullet(muzzle.global_position, bullet_scene, dir * bullet_speed)

func start_timer() -> void:
	timer.start(shoot_time * randf_range(0.8, 1.2))


func _on_timer_timeout() -> void:
	animation_player.play("shoot")


func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name == "shoot":
		animation_player.play("idle")
		start_timer()


func _on_screen_entered() -> void:
	animation_player.play("idle")
	start_timer()


func _on_screen_exited() -> void:
	animation_player.stop()
	timer.stop()

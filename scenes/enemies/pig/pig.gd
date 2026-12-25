extends EnemyBase

enum PigState {WALK, ANGRY}

@export var angry_speed: float = 60.0
@export var angry_duration: float = 2.0

@onready var sight_ray: RayCast2D = $SightRay

var pig_state: PigState = PigState.WALK
var player_ref: Player


func _ready() -> void:
	player_ref = get_tree().get_first_node_in_group(Player.GROUP_NAME)
	if !player_ref:
		push_error("NO Player found by PIG")
		queue_free()
		return
	change_state(PigState.WALK)


func _update_behaviour(_delta: float) -> void:
	detect_player()
	match pig_state:
		PigState.WALK:
			do_walk()
		PigState.ANGRY:
			do_angry()
	

func do_angry() -> void:
	direction = sign(
		player_ref.global_position.x - global_position.x
	)
	velocity.x = direction * angry_speed
	flip_sprite()


func _flip_raycast() -> void:	
	super()
	sight_ray.target_position *= -1


func detect_player() -> void:
	if sight_ray.is_colliding():
		change_state(PigState.ANGRY)

func align_rays() -> void:
	if sign(wall_ray.target_position.x) != direction:
		_flip_raycast()


func change_state(new_state: PigState) -> void:
	if hit: return
	pig_state = new_state
	match pig_state:
		PigState.WALK:
			align_rays()
			animated_sprite_2d.play("walk")
		PigState.ANGRY:
			animated_sprite_2d.play("angry")
			timer.start(angry_duration * randf_range(0.7, 1.2))
		
func _on_timer_timeout() -> void:
	if pig_state == PigState.ANGRY:
		change_state(PigState.WALK)

extends EnemyBase

enum PigState {WALK, ANGRY}

@onready var sight_ray: RayCast2D = $SightRay

var pig_state: PigState = PigState.WALK

func _update_behaviour(_delta: float) -> void:
	detect_player()
	match pig_state:
		PigState.WALK:
			do_walk()
		PigState.ANGRY:
			pass
	

func _flip_raycast() -> void:	
	super()
	sight_ray.target_position *= -1

func detect_player() -> void:
	if sight_ray.is_colliding():
		change_state(PigState.ANGRY)
	else:
		change_state(PigState.WALK)


func change_state(new_state: PigState) -> void:
	pig_state = new_state
	match pig_state:
		PigState.WALK:
			animated_sprite_2d.play("walk")
		PigState.ANGRY:
			animated_sprite_2d.play("angry")

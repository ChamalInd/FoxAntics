extends EnemyBase

enum ChickenState {WALK, JUMP}

@export var jump_force: float = -250.0
@export var walk_duration: float = 1.5

var chicken_state: ChickenState = ChickenState.WALK


func _ready() -> void:
	change_state(ChickenState.WALK)
	
	
func _update_behaviour(_delta: float) -> void:
	match chicken_state:
		ChickenState.WALK:
			do_walk()
		ChickenState.JUMP:
			if is_on_floor() and velocity.y > 0:
				change_state(ChickenState.WALK)

func change_state(new_state: ChickenState) -> void:
	chicken_state = new_state
	match chicken_state:
		ChickenState.WALK:
			animated_sprite_2d.play("walk")
			timer.start(walk_duration)
		ChickenState.JUMP:
			velocity.y = jump_force
			animated_sprite_2d.play("jump")
		
func _on_timer_timeout() -> void:
	change_state(ChickenState.JUMP)

extends EnemyBase

enum ChickenState {WALK, JUMP}

@export var jump_force: float = -250.0
@export var jump_lifetime: float = 3.0
@export var walk_duration: float = 1.5
@export var gravity_curve: Curve

var chicken_state: ChickenState = ChickenState.WALK
var in_air: float = 0.0
var gravity_multiplier: float = 1.0


func _ready() -> void:
	change_state(ChickenState.WALK)
	
	
func _update_behaviour(delta: float) -> void:
	match chicken_state:
		ChickenState.WALK:
			do_walk()
		ChickenState.JUMP:
			in_air += delta
			if is_on_floor() and velocity.y > 0:
				change_state(ChickenState.WALK)
				
				
func _apply_gravity(delta: float) -> void:
	if chicken_state == ChickenState.JUMP and gravity_curve:
		var t: float = clampf(in_air / jump_lifetime, 0.0, 1.0)
		gravity_multiplier = gravity_curve.sample(t)
		
	velocity.y += gravity * delta * gravity_multiplier
	

func change_state(new_state: ChickenState) -> void:
	if hit: return
	chicken_state = new_state
	gravity_multiplier = 1.0
	match chicken_state:
		ChickenState.WALK:
			animated_sprite_2d.play("walk")
			timer.start(walk_duration)
		ChickenState.JUMP:
			in_air = 0.0
			velocity.y = jump_force
			animated_sprite_2d.play("jump")
		
func _on_timer_timeout() -> void:
	change_state(ChickenState.JUMP)

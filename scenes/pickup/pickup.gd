extends Area2D

@onready var sound: AudioStreamPlayer2D = $Sound
@onready var anim: AnimatedSprite2D = $Anim


func _ready() -> void:
	anim.animation = (anim.sprite_frames.get_animation_names() as Array[String]).pick_random()
	anim.play()
	hide()

func _on_sound_finished() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body is not Player: return
	sound.play()
	hide()


func _on_collect_timer_timeout() -> void:
	monitoring = true
	show()
	

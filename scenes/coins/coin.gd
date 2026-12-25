extends Area2D

@onready var sound: AudioStreamPlayer2D = $Sound

const GROUP_NAME: String = "coin"


func _ready() -> void:
	add_to_group(GROUP_NAME)	


func _on_body_entered(body: Node2D) -> void:
	if body is not Player: return
	hide()
	sound.play()


func _on_sound_finished() -> void:
	queue_free()

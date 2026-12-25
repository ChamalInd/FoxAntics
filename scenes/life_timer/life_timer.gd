extends Node

@export var life_time: float = 10.0
@onready var timer: Timer = $Timer


func _ready() -> void:
	timer.start(life_time)


func _on_timer_timeout() -> void:
	get_parent().queue_free()

extends Camera2D


func _process(delta: float) -> void:
	var i: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += i * delta * 500.0

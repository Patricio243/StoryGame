extends Node2D

func update_facing_direction():
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		scale.x = sign(direction) * abs(scale.x)

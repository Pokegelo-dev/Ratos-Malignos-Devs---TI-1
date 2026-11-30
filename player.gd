extends StaticBody3D


@export var SPEED = 6


func _process(delta: float) -> void:
	var x = Input.get_axis("ui_left", "ui_right")
	var z = Input.get_axis("ui_up", "ui_down")
	position += SPEED * (Vector3.RIGHT * x + Vector3.BACK * z) * delta
	position.x = clamp(position.x, -5, 5)
	position.z = clamp(position.z, -2.7, 2.7)

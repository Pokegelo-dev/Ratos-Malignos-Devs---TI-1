extends Camera3D

@export var offset: Vector3

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	global_position = $"../Pintor".global_position + offset

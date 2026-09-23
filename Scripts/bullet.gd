class_name Bullet
extends Area3D

const LIFETIME := 4.0

var speed: float = 10
var life: float = LIFETIME

func _physics_process(delta: float) -> void:
	_process_behaviour(delta)
	_process_lifetime(delta)

func _process_behaviour(delta: float) -> void:
	global_position += -global_transform.basis.z * speed * delta

func _process_lifetime(delta: float) -> void:
	life -= delta
	if life <= 0.0:
		queue_free()

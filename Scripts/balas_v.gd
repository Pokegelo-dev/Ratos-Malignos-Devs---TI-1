extends Area3D

const LIFETIME := 4.0

var velocity: Vector3 = Vector3.ZERO
var life: float = LIFETIME


func launch(direction: Vector3, speed: float) -> void:
	velocity = direction.normalized() * speed
	if direction.length() > 0.01:
		look_at(global_position + direction, Vector3.UP)


func _physics_process(delta: float) -> void:
	global_position += velocity * delta
	life -= delta
	if life <= 0.0:
		queue_free()

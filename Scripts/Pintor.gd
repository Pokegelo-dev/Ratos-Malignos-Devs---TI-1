class_name Pintor
extends CharacterBody3D

@onready var _player_health_component: PlayerHealthComponent = %PlayerHealthComponent
const SPEED: float = 5.0

func _physics_process(delta: float) -> void:
	_process_gravity(delta)

	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _process_gravity(_delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity()

func _on_hurt_box_damage_received(source: DamageSource) -> void:
	print("Damage received: %f" % source.damage)
	_player_health_component.overload(source)


func _on_player_health_depleted() -> void:
	queue_free()

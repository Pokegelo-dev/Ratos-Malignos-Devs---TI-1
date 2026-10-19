class_name Pintor
extends CharacterBody3D

@onready var _player_health_component: PlayerHealthComponent = %PlayerHealthComponent
@onready var _camera: Camera3D = %Camera3D
@onready var _player_input: PlayerInput = %PlayerInput
@onready var _player_shooter: PlayerShooter = %PlayerShooter
const SPEED: float = 5.0

var _camera_offset: Vector3

func _ready() -> void:
	_camera_offset = _camera.global_position - global_position

func _physics_process(delta: float) -> void:
	_process_gravity(delta)
	_process_aim()
	_process_movement(delta)
	_process_shoot()
	_camera.global_position = global_position + _camera_offset

func _process_gravity(_delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity()

func _process_aim() -> void:
	rotation.y = _player_input.get_aim_rotation()

func _process_movement(_delta: float) -> void:
	var input_dir: Vector2 = _player_input.get_movement()
	var direction: Vector3 = Vector3(input_dir.x, 0, input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _process_shoot() -> void:
	if _player_input.is_shooting():
		_player_shooter.try_shoot()

func look_towards(direction: Vector2) -> void:
	if direction.is_zero_approx():
		return
	rotation.y = atan2(-direction.x, -direction.y)

func _on_hurt_box_damage_received(source: DamageSource) -> void:
	print("Damage received: %f" % source.damage)
	_player_health_component.overload(source)

func _on_player_health_depleted() -> void:
	##queue_free()
	##get_tree().change_scene_to_file("res://Cenas/game_over.tscn")
	pass

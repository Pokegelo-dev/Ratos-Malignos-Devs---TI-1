class_name PlayerShooter
extends Node3D

@export var health_component: PlayerHealthComponent
@export var bullet_scene: PackedScene
@export var overload_required: float = 5.0
@export var overload_cost: float = 1.0
@export var fire_cooldown: float = 0.3

var _shoot_cooldown: float = 0.0

func _physics_process(delta: float) -> void:
	_process_cooldowns(delta)
	rotation.y = _get_aim_direction().y
	if Input.is_action_pressed("shoot"):
		_try_shoot()

func _process_cooldowns(delta: float) -> void:
	_shoot_cooldown -= delta

func _try_shoot() -> void:
	var type: DamageSource.DamageType = health_component.get_most_overloaded_type()
	if _is_in_cool_down() or not _is_overloaded(type):
		return

	_shoot_cooldown = fire_cooldown
	health_component.relieve_overload(type, overload_required)
	_spawn_bullet(type)

func _is_in_cool_down() -> bool:
	return _shoot_cooldown > 0.0

func _is_overloaded(type: DamageSource.DamageType) -> bool:
	return health_component.get_overload(type) > overload_required

func _spawn_bullet(type: DamageSource.DamageType) -> void:
	var bullet: PaintBullet = Factory.create_paint_bullet(bullet_scene)
	
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.global_basis = Basis.looking_at(_get_aim_direction())
	
	bullet.paint(type)

func _get_aim_direction() -> Vector3:
	var direction: Vector3 = _get_mouse_aim_point() - global_position
	if direction.is_zero_approx():
		return _get_forward()
	return direction.normalized()

func _get_mouse_aim_point() -> Vector3:
	var camera: Camera3D = get_viewport().get_camera_3d()
	var mouse_position: Vector2 = get_viewport().get_mouse_position()
	var aim_plane: Plane = Plane(Vector3.UP, global_position)
	return aim_plane.intersects_ray(camera.project_ray_origin(mouse_position), camera.project_ray_normal(mouse_position)) as Vector3

func _get_forward() -> Vector3:
	return -global_basis.z

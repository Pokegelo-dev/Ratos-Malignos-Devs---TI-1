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

func _process_cooldowns(delta: float) -> void:
	_shoot_cooldown -= delta

func try_shoot() -> void:
	var type: DamageSource.DamageType = health_component.get_most_overloaded_type()
	##tipo de bala sendo determinado aqui (mudar)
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
	bullet.global_basis = global_basis
	
	bullet.paint(type)

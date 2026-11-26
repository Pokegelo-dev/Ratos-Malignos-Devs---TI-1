class_name Pintor
extends CharacterBody3D

@export var GameOverScene: String

@onready var _player_health_component: PlayerHealthComponent = %PlayerHealthComponent
@onready var _player_input: PlayerInput = %PlayerInput
@onready var _player_shooter: PlayerShooter = %PlayerShooter
const SPEED: float = 5.0
var not_shooting = true

func _ready() -> void:
	$player/AnimationPlayer.play("Idle")
	pass
func _physics_process(delta: float) -> void:
	_process_gravity(delta)
	_process_aim()
	_process_movement(delta)
	_process_shoot()

func _process_gravity(_delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity()

func _process_aim() -> void:
	rotation.y = _player_input.get_aim_rotation()

func _process_movement(_delta: float) -> void:
	var input_dir: Vector2 = _player_input.get_movement()
	var direction: Vector3 = Vector3(input_dir.x, 0, input_dir.y).normalized()
	if not_shooting:
		if direction:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
			$player/AnimationPlayer.play("Running")
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)
			$player/AnimationPlayer.play("Idle")

	move_and_slide()

func _process_shoot() -> void:
	if _player_input.is_shooting():
		not_shooting = false
		_player_shooter.try_shoot()
		$player/AnimationPlayer.play("Attack")
		
func set_shooting():
	not_shooting = true
	

func look_towards(direction: Vector2) -> void:
	if direction.is_zero_approx():
		return
	rotation.y = atan2(-direction.x, -direction.y)

##tomou dano
func _on_hurt_box_damage_received(source: DamageSource) -> void:
	_player_health_component.overload(source)
	$player/CharacterArmature/Skeleton3D/Character.damage_animation()
	$player/AnimationPlayer.play("Hit")

##morreu
func _on_player_health_depleted() -> void:
	get_tree().change_scene_to_file("res://Cenas/gameover.tscn")

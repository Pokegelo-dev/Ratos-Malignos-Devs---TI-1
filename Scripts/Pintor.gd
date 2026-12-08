class_name Pintor
extends CharacterBody3D

@export var GameOverScene: String

@onready var _player_health_component: PlayerHealthComponent = %PlayerHealthComponent
@onready var _player_input: PlayerInput = %PlayerInput
@onready var _player_shooter: PlayerShooter = %PlayerShooter
var SPEED: float = 5.0
var not_shooting = true
var primeiro_dano = false

func _ready() -> void:
	$player/AnimationPlayer.play("Idle")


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

func look_towards(direction: Vector2) -> void:
	if direction.is_zero_approx():
		return
	rotation.y = atan2(-direction.x, -direction.y)

##tomou dano
func _on_hurt_box_damage_received(source: DamageSource) -> void:
	if primeiro_dano == false:
		primeiro_dano = true
	_player_health_component.overload(source)
	$player/CharacterArmature/Skeleton3D/Character.damage_animation()
	$player/AnimationPlayer.play("Hit")
	if %PlayerHealthComponent.get_health() <= 5:
		$CysternWav.play()
	else:
		$CysternWav.stop()

##morreu
func _on_player_health_depleted() -> void:
	get_tree().paused = true
	$MetalHit.play()
	await get_tree().create_timer(0.9).timeout
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Cenas/game_over.tscn")
	

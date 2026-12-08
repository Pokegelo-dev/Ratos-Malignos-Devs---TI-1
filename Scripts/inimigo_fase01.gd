@tool
extends CharacterBody3D

@export var speed: float = 3.0
@export var prefered_distance: float = 10.0
@export var band: float = 1.4
@export var fire_cooldown: float = 2.0
@export var projectile_speed: float = 10.0

enum State {NOTHING, FOLLOWING, RUNNING, SHOOTING}

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var fire_current_cooldown: float = 0.6
var pintor: Pintor
var morreu = false
var ui_pos

var current_state: State = State.NOTHING

@export var muzzle: Marker3D
@export var look_pivot: Node3D
@export var projectile_scene: PackedScene
@onready var model:Resource

func _ready() -> void:
	pintor = _get_player()
	set_physics_process(_should_process())

func _physics_process(delta: float) -> void:
	_process_gravity(delta)
	_process_state()
	_process_behaviour(delta)
	_process_cooldowns(delta)

func _should_process() -> bool:
	return !Engine.is_editor_hint() && _all_required_variable_are_defined()

func _all_required_variable_are_defined() -> bool:
	return muzzle != null && look_pivot != null && projectile_scene != null && pintor != null

func _process_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func _process_state() -> void:
	if(is_instance_valid(pintor)):
		var to_player: Vector3 = pintor.global_position - global_position
		to_player.y = 0.0
		var distance: float = to_player.length()

		if distance < prefered_distance - band:
			current_state = State.RUNNING
		elif distance > prefered_distance + band:
			current_state = State.FOLLOWING
		else:
			current_state = State.SHOOTING

func _process_behaviour(_delta: float) -> void:
	if(is_instance_valid(pintor)):
		var to_player: Vector3 = pintor.global_position - global_position
		to_player.y = 0.0
		var distance: float = to_player.length()
		var dir: Vector3 = to_player.normalized() if distance > 0.05 else Vector3.FORWARD

		if distance > 0.05:
			var face: Vector3 = pintor.global_position
			face.y = look_pivot.global_position.y
			look_pivot.look_at(face, Vector3.UP)

		if current_state == State.FOLLOWING:
			look_at(pintor.global_position)
			$InimigosFase1/AnimationPlayer.play("Walking")
			velocity.x = dir.x * speed
			velocity.z = dir.z * speed
			_try_shoot()
		elif current_state == State.RUNNING:
			look_at(pintor.global_position)
			self.rotate(Vector3(0, 1, 0), -PI)
			$InimigosFase1/AnimationPlayer.play_backwards("Walking")
			velocity.x = - dir.x * speed
			velocity.z = - dir.z * speed
		elif current_state == State.SHOOTING:
			velocity.x = 0.0
			velocity.z = 0.0
			_try_shoot()
	
		move_and_slide()

func _process_cooldowns(delta: float) -> void:
	fire_current_cooldown -= delta

func _try_shoot() -> void:
	if fire_current_cooldown > 0.0:
		return
	
	fire_current_cooldown = fire_cooldown
	var bullet: Bullet = Factory.create_bullet(projectile_scene)
	_position_bullet(bullet)
	$ShootSound.play()

func _get_configuration_warnings() -> PackedStringArray:
	var warnings: PackedStringArray = PackedStringArray()
	if muzzle == null:
		warnings.append("The muzzle is not defined")
	if look_pivot == null:
		warnings.append("The look pivot is not defined")
	if projectile_scene == null:
		warnings.append("The projectile is not defined")
	return warnings


func _get_player() -> Pintor:
	return get_tree().get_first_node_in_group("player") as Pintor

func _position_bullet(bullet: Bullet) -> void:
	get_parent().add_child(bullet)
	bullet.global_position = muzzle.global_position
	bullet.global_rotation = muzzle.global_rotation
	(bullet.get_node("HurtBox") as Hitbox).bullet_owner = self

func _on_hurt_box_damage_received(_source: DamageSource) -> void:
	var projectile = projectile_scene.instantiate()
	var projectile_hurtbox = projectile.get_node("HurtBox")
	if(projectile_hurtbox.damage_source.get_color() != _source.get_color()):
		die()
	projectile.queue_free()

func die() -> void:
	if get_parent().has_method("add_point"):
		get_parent().add_point()
	var tween = get_tree().create_tween()
	tween.tween_property(self,"scale",Vector3(0,0,0),0.3)
	tween.tween_callback(self.queue_free)
	

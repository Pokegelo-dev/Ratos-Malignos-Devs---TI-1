extends CharacterBody3D

const SPEED := 4.0
const PREFERRED_DISTANCE := 10.0
const BAND := 1.4
const FIRE_COOLDOWN := 0.35
const PROJECTILE_SPEED := 16.0

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var fire_cd: float = 0.6
var player: Node3D

@onready var look_pivot: Node3D = $LookPivot
@onready var muzzle: Marker3D = $LookPivot/Muzzle

var projectile_scene: PackedScene = preload("res://Cenas/balas_v.tscn")


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	if player == null or not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		velocity.x = 0.0
		velocity.z = 0.0
		move_and_slide()
		return

	var to_player := player.global_position - global_position
	to_player.y = 0.0
	var distance := to_player.length()

	if distance > 0.05:
		var face := player.global_position
		face.y = look_pivot.global_position.y
		look_pivot.look_at(face, Vector3.UP)

	var dir := to_player.normalized() if distance > 0.05 else Vector3.FORWARD
	if distance < PREFERRED_DISTANCE - BAND:
		velocity.x = -dir.x * SPEED
		velocity.z = -dir.z * SPEED
	elif distance > PREFERRED_DISTANCE + BAND:
		velocity.x = dir.x * SPEED
		velocity.z = dir.z * SPEED
	else:
		velocity.x = 0.0
		velocity.z = 0.0
		_try_shoot()

	if fire_cd > 0.0:
		fire_cd -= delta

	move_and_slide()


func _try_shoot() -> void:
	if fire_cd > 0.0:
		return
	fire_cd = FIRE_COOLDOWN
	var shot: Node3D = projectile_scene.instantiate()
	get_tree().current_scene.add_child(shot)
	shot.global_position = muzzle.global_position
	var aim := (player.global_position + Vector3(0, 1.0, 0)) - muzzle.global_position
	if shot.has_method("launch"):
		shot.launch(aim.normalized(), PROJECTILE_SPEED)

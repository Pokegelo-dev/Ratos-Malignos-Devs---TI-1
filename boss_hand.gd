extends Area3D

@export var blue_projectile_scene: PackedScene
@export var fire_cooldown: float = 0.5
var fire_current_cooldown = 0.0

var initial_position : Vector3
func _ready() -> void:
	initial_position = global_position

func attack_red_slam() -> void:
	await hover_player()
	await return_to_starting_position()
	
func attack_blue_shots() -> void:
	var timer = 0.0

	while timer < 10.0:
		var delta = get_process_delta_time()
		look_at_player()
		move_towards_player(delta)
		try_shoot()
		
		update_cooldown(delta)
		timer += delta
		
		await get_tree().process_frame
	await return_to_starting_position()

func attack_green_grab() -> void:
	await return_to_starting_position()

func hover_player() -> void:
	var timer = 0.0
		
	while timer < 5.0:
		var target = $"../../Pintor".global_position + Vector3(0, 10, 0)
		global_position = global_position.move_toward(target, 10.0 * get_process_delta_time())
		
		timer += get_process_delta_time()
		await get_tree().process_frame

func update_cooldown(delta: float) -> void:
	fire_current_cooldown = maxf(0.0, fire_current_cooldown - delta)

func try_shoot() -> void:
	if fire_current_cooldown > 0.0:
		return
	
	fire_current_cooldown = fire_cooldown
	var bullet: Bullet = Factory.create_bullet(blue_projectile_scene)
	_position_bullet(bullet)

func _position_bullet(bullet: Bullet) -> void:
	get_parent().add_child(bullet)
	bullet.global_position = $Muzzle.global_position
	bullet.global_rotation = $Muzzle.global_rotation

func look_at_player() -> void:
	var target = $"../../Pintor".global_position
	look_at(target, Vector3.UP)

func move_towards_player(delta: float) -> void:
	var player = $"../../Pintor"
	var direction = global_position - player.global_position
	direction.y = 0
	direction = direction.normalized()

	var target = player.global_position + direction * 5.0
	target.y = global_position.y

	global_position = global_position.move_toward(target, 10.0 * delta)

func return_to_starting_position() -> void:
	var tween = create_tween()
	tween.tween_property(self, "global_position", initial_position, 1.5)
	await tween.finished

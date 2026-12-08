extends Area3D

@export var blue_projectile_scene: PackedScene
@export var fire_cooldown: float = 0.5
@export var hover_time: float = 2.0
@export var current_damage := DamageSource.new()
var fire_current_cooldown = 0.0

var initial_position : Vector3
var initial_rotation : Vector3
func _ready() -> void:
	$ModelosMaoBoss/AnimationPlayer.play("DefaultMao")
	initial_position = global_position
	initial_rotation = global_rotation

func attack_red_slam() -> void:
	current_damage.damage_type = DamageSource.DamageType.PAINT_RED
	current_damage.damage = 7
	
	for i in range(3):
		await hover_player()
		if not is_inside_tree():
			return
		await slam()
		if not is_inside_tree():
			return
		$Explodemini.play()
		await get_tree().create_timer(3).timeout
		await get_tree().create_timer(0.5).timeout

	await return_to_starting_position()

func attack_blue_shots() -> void:
	current_damage.damage_type = DamageSource.DamageType.PAINT_BLUE
	current_damage.damage = 1
	var timer = 0.0

	while timer < 10.0:
		var delta = get_process_delta_time()
		look_at_player()
		move_towards_player(delta)
		try_shoot()

		update_cooldown(delta)
		timer += delta

		await get_tree().process_frame
		if not is_inside_tree():
			return

	await return_to_starting_position()

func attack_green_grab() -> void:
	current_damage.damage_type = DamageSource.DamageType.EGIPCIAN_MAGIC
	current_damage.damage = 6

	var start_positions = $"../HandPositions/StartingPositions".get_children()
	var finish_positions = $"../HandPositions/FinishingPosition".get_children()
	var first_position = randi_range(0, 2)

	for i in range(3):
		var index = (first_position + i) % 3

		await move_to_position(start_positions[index].global_position)
		if not is_inside_tree():
			return
		await move_to_position(finish_positions[index].global_position)
		if not is_inside_tree():
			return

	await return_to_starting_position()

func hover_player() -> void:
	$ModelosMaoBoss/AnimationPlayer.play("FecharMao")
	var timer = 0.0

	while timer < hover_time:
		var target = $"../../Pintor".global_position + Vector3(0, 8, 0)
		global_position = global_position.move_toward(target, 30.0 * get_process_delta_time())
		timer += get_process_delta_time()
		await get_tree().process_frame
		if not is_inside_tree():
			return

func slam() ->void:
	var player = $"../../Pintor"
	var target = player.global_position

	while global_position.distance_to(target) > 0.1:
		var delta = get_process_delta_time()
		global_position = global_position.move_toward(target, 30.0 * delta)
		await get_tree().process_frame
		if not is_inside_tree():
			return

func update_cooldown(delta: float) -> void:
	fire_current_cooldown = maxf(0.0, fire_current_cooldown - delta)

func try_shoot() -> void:
	if fire_current_cooldown > 0.0:
		return

	fire_current_cooldown = fire_cooldown
	var bullet: Bullet = Factory.create_bullet(blue_projectile_scene)
	_position_bullet(bullet)
	$WetSplat11.play()

func _position_bullet(bullet: Bullet) -> void:
	get_parent().add_child(bullet)
	bullet.global_position = $Muzzle.global_position
	bullet.global_rotation = $Muzzle.global_rotation

func look_at_player() -> void:
	$ModelosMaoBoss/AnimationPlayer.play("AtirarMao", -1, 2)
	var target = $"../../Pintor".global_position
	look_at(target, Vector3.UP)

func move_towards_player(delta: float) -> void:
	var player = $"../../Pintor"
	var direction = global_position - player.global_position
	direction.y = 0
	direction = direction.normalized()

	var target = player.global_position + direction * 8.0
	target.y = global_position.y

	global_position = global_position.move_toward(target, 10.0 * delta)

func move_to_position(target: Vector3) -> void:
	var direction = target - global_position
	direction.y = 0

	var target_rotation = global_rotation
	target_rotation.y = atan2(-direction.x, -direction.z)

	var tween = create_tween()
	tween.set_parallel(true)

	tween.tween_property(self, "global_position", target, 0.8)
	tween.tween_property(self, "global_rotation", target_rotation, 0.3)
	await tween.finished
	if not is_inside_tree():
		return

func return_to_starting_position() -> void:
	$ModelosMaoBoss/AnimationPlayer.play("DefaultMao")
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "global_position", initial_position, 1)
	tween.tween_property(self, "global_rotation", initial_rotation, 2)
	await tween.finished

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		##da dano aq
		body.get_node("HurtBoxPlayer").damage(current_damage)

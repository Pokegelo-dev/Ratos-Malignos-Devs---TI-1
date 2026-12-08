class_name PlayerShooter
extends Node3D

@export var selected_paint: DamageSource.DamageType
@export var health_component: PlayerHealthComponent
@export var bullet_scene: PackedScene
@export var overload_required: float = 3.0
@export var overload_cost: float = 1.0
@export var fire_cooldown: float = 0.3

@export var avaliable_paints: Array[DamageSource.DamageType] = []
var selected_index: int
var _shoot_cooldown: float = 0.0

var azul: CompressedTexture2D = load("res://Images/UIAssets/blueCursor.png")
var verde: CompressedTexture2D = load("res://Images/UIAssets/greenCursor.png")
var vermelho: CompressedTexture2D = load("res://Images/UIAssets/redCursor.png")

@onready var shoot_sound: AudioStreamPlayer = $ShootSound

func _ready() -> void:
	avaliable_paints.append(DamageSource.DamageType.NONE)
	selected_paint = DamageSource.DamageType.NONE
	selected_index = 0

func _physics_process(delta: float) -> void:
	_process_cooldowns(delta)

func _process_cooldowns(delta: float) -> void:
	_shoot_cooldown -= delta

func try_shoot() -> void:
	var type: DamageSource.DamageType = selected_paint

	if _is_in_cool_down() or not _is_overloaded(type):
		return

	_shoot_cooldown = fire_cooldown
	health_component.relieve_overload(type, overload_required)
	_spawn_bullet(type)
	_play_shoot_sound()

func _play_shoot_sound() -> void:
	if shoot_sound == null:
		print("TOCANDO SOM: ")
		return
	shoot_sound.pitch_scale = randf_range(0.95, 1.05)
	shoot_sound.play()

func _is_in_cool_down() -> bool:
	return _shoot_cooldown > 0.0

func _is_overloaded(type: DamageSource.DamageType) -> bool:
	return health_component.get_overload(type) > overload_required

func _spawn_bullet(type: DamageSource.DamageType) -> void:
	var bullet: PaintBullet = Factory.create_paint_bullet(bullet_scene)
	bullet.hitbox.bullet_owner = get_parent()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	bullet.global_basis = global_basis
	
	bullet.paint(type)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("scroll_up"):
		select_paint_up()
	elif Input.is_action_just_pressed("scroll_down"):
		select_paint_down()

func select_paint_up() -> void:
	if !avaliable_paints.is_empty():
		selected_index = (selected_index + 1) % avaliable_paints.size()
		selected_paint = avaliable_paints[selected_index]
	$"../TextureRect/PlayerHealthBar".queue_redraw()
	if selected_paint == 1:
		Input.set_custom_mouse_cursor(vermelho)
	elif selected_paint == 3:
		Input.set_custom_mouse_cursor(verde)
	elif selected_paint == 0:
		Input.set_custom_mouse_cursor(azul)

func select_paint_down() -> void:
	if !avaliable_paints.is_empty():
		selected_index = (selected_index - 1 + avaliable_paints.size()) % avaliable_paints.size()
		selected_paint = avaliable_paints[selected_index]
	$"../TextureRect/PlayerHealthBar".queue_redraw()
	if selected_paint == 1:
		Input.set_custom_mouse_cursor(vermelho)
	elif selected_paint == 3:
		Input.set_custom_mouse_cursor(verde)
	elif selected_paint == 0:
		Input.set_custom_mouse_cursor(azul)

func reload_avaliable_paints() -> void:
	avaliable_paints.clear()
	for type in health_component.overloads:
		if health_component.get_overload(type) > overload_required:
			avaliable_paints.append(type)

	if (selected_paint == DamageSource.DamageType.NONE && !avaliable_paints.is_empty()):
		selected_index = 0
		selected_paint = avaliable_paints[selected_index]
		$"../TextureRect/PlayerHealthBar".queue_redraw()

func _on_player_health_component_overload_changed(type: DamageSource.DamageType, ammount: float) -> void:
	reload_avaliable_paints()

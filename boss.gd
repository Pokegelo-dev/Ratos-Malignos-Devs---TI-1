#class_name Boss
extends Area3D

enum State { WAITING, RED_SLAM, BLUE_SHOTS, GREEN_GRAB}
@export var current_state: State
@export var health : int
@export var cooldown :int

signal health_depleted

func _ready() -> void:
	await get_tree().create_timer(cooldown).timeout
	start_attacking()

func start_attacking() -> void:
	while health>0:
		var chosen_attack = choose_attack()
		await attack(chosen_attack)
		
		current_state = State.WAITING
		await get_tree().create_timer(cooldown).timeout

func choose_attack() -> int:
	return randi_range(1,3)

func attack(num: int) -> void:
	match(num):
		1:
			current_state = State.RED_SLAM
			await $boss_hand.attack_red_slam()
		2:
			current_state = State.BLUE_SHOTS
			await $boss_hand.attack_blue_shots()
		3:
			current_state = State.GREEN_GRAB
			await $boss_hand2.attack_green_grab()

func take_damage() -> void:
	health -=1
	health_depleted.emit()
	if(health <= 0):
		die()

func die() -> void:
	#botar mecanicas de morte quaisquer q sejam
	pass

func _on_body_entered(body: Node3D) -> void:
	if(body.is_in_group("bullet")):
		take_damage()

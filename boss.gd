#class_name Boss
extends Area3D

enum State { WAITING, RED_SLAM, BLUE_SHOTS, GREEN_GRAB}
@export var current_state: State
@export var health : int
@export var cooldown :int

signal health_depleted

func _ready() -> void:
	$Label.text = "Vida do boss: " + str(health) 
	await get_tree().create_timer(cooldown).timeout
	start_attacking()

func start_attacking() -> void:
	while health>0:
		var chosen_attack = choose_attack()
		await attack(chosen_attack)
		
		current_state = State.WAITING
		await get_tree().create_timer(cooldown).timeout

func choose_hand() -> int:
	return randi_range(1,2)

func choose_attack() -> int:
	return 3#forcar ataque aqui se necessário
	return randi_range(1,3)

func attack(num: int) -> void:
	var chosen_hand = choose_hand()
	match(num):
		1:
			current_state = State.RED_SLAM
			if chosen_hand == 1: await $boss_hand.attack_red_slam()
			else: await $boss_hand2.attack_red_slam()
		2:
			current_state = State.BLUE_SHOTS
			if chosen_hand == 1: await $boss_hand.attack_blue_shots()
			else: await $boss_hand2.attack_blue_shots()
		3:
			current_state = State.GREEN_GRAB
			if chosen_hand == 1: await $boss_hand2.attack_green_grab()
			else: await $boss_hand2.attack_green_grab()

func take_damage() -> void:
	health -=1
	health_depleted.emit()
	$Label.text = "Vida do boss: " + str(health) 
	if(health <= 0):
		die()

func die() -> void:
	#botar mecanicas de morte quaisquer q sejam
	pass

func _on_boss_hand_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		pass

func _on_area_entered(area: Area3D) -> void:
	print("areaentered")
	if(area.is_in_group("bullet")):
		print(" group bullet")
		take_damage()

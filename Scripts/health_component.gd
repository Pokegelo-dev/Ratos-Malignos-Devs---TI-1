@tool
class_name HealthComponent
extends Node

signal health_depleted

@export var max_health: float = 10.0: get = get_max_health, set = set_max_health
@export var health: float = 10.0: get = get_health, set = set_health

func set_health(value: float) -> void:
	health = clamp(value, 0, max_health)
	if health == 0:
		health_depleted.emit()

func get_health() -> float:
	return health

func set_max_health(value: float) -> void:
	max_health = value
	set_health(health)

func get_max_health() -> float:
	return max_health

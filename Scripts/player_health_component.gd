@tool
class_name PlayerHealthComponent
extends HealthComponent

signal overload_changed(type: DamageSource.DamageType, ammount: float)
signal choosing_color

@export var overloads: Dictionary[DamageSource.DamageType, float] = {}: set = set_overloads

func _validate_property(property: Dictionary) -> void:
	if property.name == "health":
		property.usage = PROPERTY_USAGE_NONE

func set_overloads(value: Dictionary[DamageSource.DamageType, float]) -> void:
	overloads = value
	for type: DamageSource.DamageType in overloads:
		overload_changed.emit(type, overloads[type])
	_check_depleted()

func set_health(_value: float) -> void:
	push_error("setting the health is not supported for PlayerHealthComponent")

func get_health() -> float:
	return max(max_health - get_total_overload(), 0.0)

func set_max_health(value: float) -> void:
	max_health = value
	_check_depleted()

func get_max_health() -> float:
	return max_health

func overload(source: DamageSource) -> void:
	overload_paint(source.damage_type, source.damage)

func overload_paint(type: DamageSource.DamageType, ammount: float) -> void:
	_set_overload(type, get_overload(type) + ammount)

func relieve_overload(type: DamageSource.DamageType, ammount: float) -> void:
	_set_overload(type, max(get_overload(type) - ammount, 0.0))

func _set_overload(type: DamageSource.DamageType, ammount: float) -> void:
	overloads[type] = ammount
	overload_changed.emit(type, ammount)
	_check_depleted()

func get_overload(type: DamageSource.DamageType) -> float:
	return overloads.get(type, 0.0)

func get_most_overloaded_type() -> DamageSource.DamageType:
	var most_overloaded: DamageSource.DamageType = DamageSource.DamageType.NONE

	for type: DamageSource.DamageType in overloads:
		if get_overload(type) > get_overload(most_overloaded):
			most_overloaded = type
			
	return most_overloaded

func get_total_overload() -> float:
	var total: float = 0.0

	for ammount: float in overloads.values():
		total += ammount

	return total

func _check_depleted() -> void:
	if get_health() <= 0:
		health_depleted.emit()

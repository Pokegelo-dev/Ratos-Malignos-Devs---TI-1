@tool
class_name Hitbox
extends Area3D

@export var damage_source: DamageSource

func _ready() -> void:
	monitoring = true
	monitorable = false
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area3D) -> void:
	var hurtbox: HurtBox = area as HurtBox
	if damage_source == null || hurtbox == null:
		return

	hurtbox.damage(damage_source)

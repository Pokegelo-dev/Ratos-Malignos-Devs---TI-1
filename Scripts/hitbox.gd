@tool
class_name Hitbox
extends Area3D

@export var damage_source: DamageSource
var bullet_owner: Node3D

func _ready() -> void:
	monitoring = true
	monitorable = false
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area3D) -> void:
	print("Área detectada: ", area.name)
	var hurtbox: HurtBox = area as HurtBox
	if damage_source == null || hurtbox == null:
		return
	if hurtbox.get_parent() == bullet_owner:
		return
	
	hurtbox.damage(damage_source)
	get_parent().queue_free()

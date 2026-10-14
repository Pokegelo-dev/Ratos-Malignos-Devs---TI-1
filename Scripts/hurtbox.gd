@tool
class_name HurtBox
extends Area3D

signal damage_received(source: DamageSource)

func _ready() -> void:
	monitoring = false
	monitorable = true

func damage(source: DamageSource) -> void:
	damage_received.emit(source)

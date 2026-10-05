class_name PaintBullet
extends Bullet

@export var mesh: MeshInstance3D
@export var hitbox: Hitbox

func paint(type: DamageSource.DamageType) -> void:
	_paint_damage_source(type)
	_paint_mesh(DamageSource.get_damage_color(type))

func _paint_damage_source(type: DamageSource.DamageType) -> void:
	var damage_source: DamageSource = hitbox.damage_source.duplicate() as DamageSource
	damage_source.damage_type = type
	hitbox.damage_source = damage_source

func _paint_mesh(color: Color) -> void:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_color = color
	mesh.material_override = material

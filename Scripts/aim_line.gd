class_name AimLine
extends MeshInstance3D

@export var length: float = 10.0
@export var start_offset: float = 1.0
@export var thickness: float = 0.12


func _ready() -> void:
	var box: BoxMesh = BoxMesh.new()
	box.size = Vector3(thickness, 0.02, length)
	mesh = box
	position = Vector3(0.0, 0.0, -(start_offset + length * 0.5))

	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_color = Color(1.0, 0.0, 0.0)
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.no_depth_test = true
	material_override = material

	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

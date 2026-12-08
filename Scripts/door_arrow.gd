class_name DoorArrow
extends MeshInstance3D

var target
var player

func _ready() -> void:
	top_level = true
	player = get_parent()
	var prism = PrismMesh.new()
	prism.size = Vector3(1, 1.5, 0.1)
	mesh = prism
	var material = StandardMaterial3D.new()
	material.albedo_color = Color(1, 0.85, 0.1)
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.no_depth_test = true
	material_override = material
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

func _process(_delta: float) -> void:
	var direction = target.global_position - player.global_position
	direction.y = 0
	visible = direction.length() > 6
	direction = direction.normalized()
	global_position = player.global_position + direction * 3.5
	rotation = Vector3(-PI / 2, atan2(-direction.x, -direction.z), 0)

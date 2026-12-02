class_name AimLine
extends MeshInstance3D
## Linha vermelha que mostra para onde o tiro vai.
## É criada pelo PlayerInput como filha do jogador, então gira junto com ele
## (o tiro sai para a frente do jogador, no eixo -Z local).

@export var length: float = 10.0        ## comprimento da linha
@export var start_offset: float = 1.0   ## distância entre o jogador e o começo da linha
@export var thickness: float = 0.12     ## espessura (largura) da linha


func _ready() -> void:
	var box: BoxMesh = BoxMesh.new()
	box.size = Vector3(thickness, 0.02, length)
	mesh = box
	position = Vector3(0.0, 0.0, -(start_offset + length * 0.5))

	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_color = Color(1.0, 0.0, 0.0)
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.no_depth_test = true  # sempre visível, mesmo atrás de objetos
	material_override = material

	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

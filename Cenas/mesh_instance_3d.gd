extends MeshInstance3D

@onready var tween

func damage_animation() -> void:
	var material = get_active_material(0)
	if(get_tree() != null):
		tween = get_tree().create_tween()
		tween.tween_property(material,"albedo_color", Color.RED, 0.2)
		tween.tween_property(material,"albedo_color", Color.WHITE,0.2)

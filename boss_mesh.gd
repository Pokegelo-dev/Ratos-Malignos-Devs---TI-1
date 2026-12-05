extends MeshInstance3D

@onready var tween

func damage_animation() -> void:
	print("animacao")
	if get_tree() != null:
		var material1 = get_active_material(0)
		var material2 = get_active_material(1)

		material1.emission_enabled = true
		material2.emission_enabled = true

		material1.emission = Color.WHITE
		material2.emission = Color.WHITE

		material1.emission_energy_multiplier = 0.0
		material2.emission_energy_multiplier = 0.0

		tween = get_tree().create_tween()

		tween.tween_property(material1, "emission_energy_multiplier", 1.5, 0.1)
		tween.parallel().tween_property(material2, "emission_energy_multiplier", 1, 0.1)

		tween.chain().tween_property(material1, "emission_energy_multiplier", 0.0, 0.15)
		tween.parallel().tween_property(material2, "emission_energy_multiplier", 0.0, 0.15)

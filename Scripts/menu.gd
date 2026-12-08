extends Node3D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		var cam: Camera3D = get_viewport().get_camera_3d()
		var mouse_pos: Vector2 = get_viewport().get_mouse_position()

		var ray_origin: Vector3 = cam.project_ray_origin(mouse_pos)
		var ray_end: Vector3 = ray_origin + cam.project_ray_normal(mouse_pos) * 15

		var query = PhysicsRayQueryParameters3D.create(ray_origin, ray_end)
		var space_state = get_world_3d().direct_space_state
		var result = space_state.intersect_ray(query)

		if result:
			const TUTORIAL_SCENE: String = "res://Cenas/tutorial.tscn"
			var collider = result.collider
			if collider == $"../options/start":
				$"../MenuSelectionClick".play()
				await get_tree().create_timer(0.1).timeout
				get_tree().change_scene_to_file(Global.checkpoint)
			elif collider == $"../options/credits":
				$"../MenuSelectionClick".play()
				await get_tree().create_timer(0.1).timeout
				get_tree().change_scene_to_file("res://Cenas/creditos_main.tscn")
			elif collider == $"../options/tutorial":
				$"../MenuSelectionClick".play()
				await get_tree().create_timer(0.1).timeout
				get_tree().change_scene_to_file(TUTORIAL_SCENE)

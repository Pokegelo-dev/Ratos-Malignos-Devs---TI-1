extends Control

func _on_button_pressed() -> void:
	const TUTORIAL_SCENE: String = "uid://dfxrvi47p5780"
	get_tree().change_scene_to_file(TUTORIAL_SCENE)

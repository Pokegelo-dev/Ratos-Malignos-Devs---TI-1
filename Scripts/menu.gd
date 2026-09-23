extends Control

func _on_button_pressed() -> void:
	const JOGO_SCENE: String = "uid://dg4xf2doqau86"
	get_tree().change_scene_to_file(JOGO_SCENE)

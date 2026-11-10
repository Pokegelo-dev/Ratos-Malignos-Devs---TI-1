extends Control

func _on_button_pressed() -> void:
	const FIRST_LEVEL: String = "uid://dg4xf2doqau86" 
	get_tree().change_scene_to_file(FIRST_LEVEL)

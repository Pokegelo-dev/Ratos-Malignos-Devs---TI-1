extends Control

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/Menu.tscn")

func _on_jogar_novamente_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/fase_1.tscn")


func _on_fases_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/fases.tscn")

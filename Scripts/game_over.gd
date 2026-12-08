extends Control

func _on_button_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/Menu.tscn")

func _on_jogar_novamente_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file(Global.checkpoint)


func _on_fases_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/fases.tscn")

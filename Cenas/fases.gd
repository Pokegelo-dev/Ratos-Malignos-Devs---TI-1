extends Control


func _on_menu_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/Menu.tscn")


func _on_fase_1_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/fase_1.tscn")


func _on_fase_2_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/fase_2.tscn")


func _on_boss_pressed() -> void:
	$MenuSelectionClick.play()
	await  get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/fase_final.tscn")

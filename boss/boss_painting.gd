extends Node3D

var vida = 4

func _process(delta: float) -> void:
	if vida <= 0:
		get_tree().change_scene_to_file("res://Cenas/you_won.tscn")

func _on_area_3d_area_entered(area: Area3D) -> void:
	if !area.is_in_group("player"):
		vida -= 1
		print("bull")
	print(vida)
	

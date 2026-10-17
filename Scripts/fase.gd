extends Node

@export var points: int

func reload_points_label() -> void:
	$Points.text = "Pontos:" + str(points)

func _ready() -> void:
	points = 0
	reload_points_label()

func add_point() -> void:
	points +=1
	reload_points_label()
	if(points >= 10):
		unlock_next_level_door()

func unlock_next_level_door() -> void:
	$World/doorNextLevel.unlock()

func next_level() -> void:
	get_tree().change_scene_to_file("res://Cenas/fase_2.tscn")

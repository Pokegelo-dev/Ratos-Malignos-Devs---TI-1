extends Node

@export var points: int

func reload_points_label() -> void:
	$UI/Points.text = "Pontos:" + str(points)

func _ready() -> void:
	points = 0
	reload_points_label()
	$enemy_spawner.start_spawning()
	$enemy_spawner2.start_spawning()
	$enemy_spawner3.start_spawning()

func add_point() -> void:
	points +=1
	reload_points_label()
	if(points >= 10):
		unlock_next_level_door()

func unlock_next_level_door() -> void:
	$World/doorNextLevel.unlock()
	$UI/Label.visible = true


func next_level() -> void:
	get_tree().change_scene_to_file("res://you_won.tscn")
	points = 0


func _on_door_next_level_player_entered() -> void:
	next_level()

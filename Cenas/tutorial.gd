extends Node

var NEXT_LEVEL = "res://Cenas/fase_1.tscn"

func _process(delta: float) -> void:
	if $Node3D2/doorNextLevel.player_entered:
		next_level()

func unlock_next_level_door() -> void:
	$Node3D2/doorNextLevel.unlock()
	print("$Node3D2/doorNextLevel.unlock()")

func next_level() -> void:
	get_tree().change_scene_to_file(NEXT_LEVEL)

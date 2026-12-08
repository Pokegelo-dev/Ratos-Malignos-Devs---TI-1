extends Node

@export var door_path: NodePath
@export var points: int
@export var NEXT_LEVEL: String
var spawners = []

func _ready() -> void:
	reload_points_label()
	spawners = get_tree().get_nodes_in_group("spawner")
	reload_points_label()
	for spawner in spawners:
		spawner.start_spawning()
	

func reload_points_label() -> void:
	$UI/Points.text = "Pontos:" + str(points)


func add_point() -> void:
	points +=1
	reload_points_label()
	if(points >= 10):
		unlock_next_level_door()
		$FaseConcluida.play()

func unlock_next_level_door() -> void:
	get_node(door_path).unlock()
	get_node(door_path).show_arrow()
	$UI/Label.visible = true

func next_level() -> void:
	get_tree().change_scene_to_file(NEXT_LEVEL)

func _on_door_next_level_player_entered() -> void:
	next_level()

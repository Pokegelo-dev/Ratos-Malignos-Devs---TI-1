extends Node3D

class_name spawner

@export var time: float #em SEGUNDOS
@export var enemy: PackedScene

func wait() -> SceneTreeTimer:
	return get_tree().create_timer(time)

var should_spawn
func _ready() -> void:
	should_spawn = true

func start_spawning() -> void:
	while(get_parent().get_parent().points <= 10 && should_spawn):
		var inimigo = enemy.instantiate()
		inimigo.global_position = pick_random_position()
		get_tree().current_scene.add_child(inimigo)
		var timer = get_tree().create_timer(time)
		await timer.timeout
		print("timeout")

func pick_random_position() -> Vector3:
	var x = randf_range(-27,27)
	var z = randf_range(-27,27)
	var position = Vector3(x,global_position.y+1,z)
	return position

func stop_spawning() -> void:
	should_spawn = false

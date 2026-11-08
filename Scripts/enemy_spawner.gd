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
		var position = Vector3(global_position.x,global_position.y +1, global_position.z)
		inimigo.position = position
		get_tree().current_scene.add_child(inimigo)
		await wait().timeout

func stop_spawning() -> void:
	should_spawn = false

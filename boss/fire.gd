extends Area3D

@export var speed:float = 15
var boss: Boss
var target:Vector3
var direcao:= Vector3.ZERO

func _ready() -> void:
	boss = _get_boss()
	target = boss.target

func _process(delta: float) -> void:
	if direcao == Vector3.ZERO:
		direcao = (target - global_position).normalized()
	global_position += direcao * delta * speed
	pass

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()

func _get_boss()-> Boss:
	return get_tree().get_first_node_in_group("boss") as Boss

extends Timer

enum State {FASE01,
			FASE02,
			FASE03}
@export var state:State
@onready var time = $"."
var boss:Boss

func _ready() -> void:
	boss = get_parent()

func _process(delta: float) -> void:
	match (state):
		State.FASE01:
			fase01_process(delta)
		State.FASE02:
			fase02_process()
		State.FASE03:
			fase03_process()
	pass

func fase01_start()->void:
	$"../ModelosMaoBoss".visible = false
	var area = (randi_range(1, 3))
	var x = 0
	$"../ModelosMaoBoss2".global_rotation_degrees = Vector3(0, 0, 0)
	print(area)
	if area == 1:
		x = -4
	elif area == 2:
		x = 0
	elif area == 3:
		x = 4
	var tween = get_tree().create_tween()
	tween.tween_property($"../ModelosMaoBoss2", "global_position", Vector3(x, 0, 7), 0.3)
	boss.direita.play("SocarMao")
	$"../ModelosMaoBoss".visible = true

func fase02_start()->void:
	$"../ModelosMaoBoss2".global_position = Vector3(-3, 0, 0)
	boss.direita.play("AnimationMao")
	boss.target = $"../../Node3D/Pintor".global_position
	
func fase03_start()->void:
	$"../ModelosMaoBoss2".global_position = Vector3(-3, 0, 1.5)
	$"../ModelosMaoBoss2".global_rotation_degrees = Vector3(0, 0, 0)
	boss.esquerda.play("DefaultMaoEsquerda")
	boss.direita.play("DefaultMao")

func fase01_process(delta)->void:
	pass

func fase02_process()->void:
	boss.direita.play("AtirarMao", -1, 2)
	boss.target = $"../../Node3D/Pintor".global_position
	boss.follow()
	boss.shooting()

func fase03_process()->void:
	pass
	
func change_state(new_state:State)->void:
	match (new_state):
		State.FASE01:
			fase01_start()
		State.FASE02:
			fase02_start()
		State.FASE03:
			fase03_start()

	state = new_state
	pass

func _on_timeout() -> void:
	var s = randi_range(0, State.size()-1)
	state = s as State
	print_rich("[color=green]State[/color]" + str(state))
	change_state(state)

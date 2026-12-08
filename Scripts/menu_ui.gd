extends PlayerInput

var alvo
const TUTORIAL_SCENE: String = "res://Cenas/tutorial.tscn"

func _ready() -> void:
	if _is_using_mouse() == true:
		$Control.visible = false
		
func _process(delta: float) -> void:
	alvo = $"../..".alvo
	if alvo == 0:
		$Control/Start.visible = true
		$Control/creditos.visible = false
		$Control/tutorial.visible = false
	elif alvo == 1:
		$Control/creditos.visible = true
		$Control/tutorial.visible = false
		$Control/Start.visible = false
	elif alvo == 2:
		$Control/creditos.visible = false
		$Control/tutorial.visible = true
		$Control/Start.visible = false


func _on_start_pressed() -> void:
	$"../MenuSelectionClick".play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file(Global.checkpoint)

func _on_creditos_pressed() -> void:
	$"../MenuSelectionClick".play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file("res://Cenas/creditos_main.tscn")

func _on_tutorial_pressed() -> void:
	$"../MenuSelectionClick".play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file(TUTORIAL_SCENE)

extends PlayerInput

var alvo
const TUTORIAL_SCENE: String = "uid://dfxrvi47p5780"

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
	get_tree().change_scene_to_file(TUTORIAL_SCENE)

func _on_creditos_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/you_won.tscn")

func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/fase_2.tscn")

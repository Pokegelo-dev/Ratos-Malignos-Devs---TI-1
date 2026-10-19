class_name TouchControls
extends Control

@export var player_input: PlayerInput

func _ready() -> void:
	player_input.input_method_changed.connect(_on_input_method_changed)
	_update_visibility(player_input.input_method)

func _on_input_method_changed() -> void:
	_update_visibility(player_input.input_method)

func _update_visibility(method: PlayerInput.InputMethod) -> void:
	visible = method == PlayerInput.InputMethod.TOUCH


func _on_paint_select_up_pressed() -> void:
	$"../Pintor".PlayerShooter.select_paint_up()

func _on_paint_select_down_pressed() -> void:
	$"../Pintor".PlayerShooter.select_paint_down()

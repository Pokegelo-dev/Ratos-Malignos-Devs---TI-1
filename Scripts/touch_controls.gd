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

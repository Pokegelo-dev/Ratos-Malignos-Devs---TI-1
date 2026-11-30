class_name TouchControls
extends Control

@export var player_input: PlayerInput
@onready var color

func _ready() -> void:
	player_input.input_method_changed.connect(_on_input_method_changed)
	_update_visibility(player_input.input_method)
	
func _process(delta: float) -> void:
	color = $"../Node3D/Pintor/PlayerShooter".selected_paint
	print(color)
	var azul:CompressedTexture2D = load("res://Images/UIAssets/MiddleShootButtonBlue.png")
	var verde:CompressedTexture2D = load("res://Images/UIAssets/MiddleShootButtonGreen.png")
	var vermelho:CompressedTexture2D = load("res://Images/UIAssets/MiddleShootButtonRed.png")
	if color == 1:
		$ShootButton.icon = vermelho
		$"../UI/TextureRect".texture = vermelho 
	elif color == 3:
		$ShootButton.icon = verde
		$"../UI/TextureRect".texture = verde
	elif color == 0:
		$ShootButton.icon = azul
		$"../UI/TextureRect".texture = azul

func _on_input_method_changed() -> void:
	_update_visibility(player_input.input_method)

func _update_visibility(method: PlayerInput.InputMethod) -> void:
	visible = method == PlayerInput.InputMethod.TOUCH

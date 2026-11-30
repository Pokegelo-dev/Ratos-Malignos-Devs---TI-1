extends Node

@onready var color
var shooter

var arrow = load("res://Images/UIAssets/cursor.png")
var azul:CompressedTexture2D = load("res://Images/UIAssets/blueCursor.png")
var verde:CompressedTexture2D = load("res://Images/UIAssets/greenCursor.png")
var vermelho:CompressedTexture2D = load("res://Images/UIAssets/redCursor.png")


func _ready() -> void:
	Input.set_custom_mouse_cursor(arrow)
	shooter = get_tree().current_scene.find_child("PlayerShooter", true, false)

func _process(delta: float) -> void:
	if shooter:
		color = shooter.selected_paint
	if color == 1:
		Input.set_custom_mouse_cursor(vermelho)
	elif color == 3:
		Input.set_custom_mouse_cursor(verde)
	elif color == 0:
		Input.set_custom_mouse_cursor(azul)

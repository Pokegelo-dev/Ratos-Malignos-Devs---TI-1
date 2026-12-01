extends Node

var arrow = load("res://Images/UIAssets/cursor.png")

func _ready() -> void:
	Input.set_custom_mouse_cursor(arrow)

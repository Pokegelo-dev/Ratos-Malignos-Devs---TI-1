extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.checkpoint = "res://Cenas/fase_1.tscn"
	$"../BattleInTheWinter".play()

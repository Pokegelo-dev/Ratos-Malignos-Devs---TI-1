extends Node

@onready var musica = $ZanderNoriegaPerpetualTension

func _ready() -> void:
	Global.checkpoint = "res://Cenas/fase_boss.tscn"
	musica.play()

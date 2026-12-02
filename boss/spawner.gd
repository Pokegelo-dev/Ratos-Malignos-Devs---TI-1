extends Marker3D

@export var laser:PackedScene
var can_shoot

func shoot():
	if can_shoot:
		var fire = laser.instantiate()
		get_tree().root.add_child(fire)
		fire.global_position = global_position
	can_shoot = false
	pass


func _on_timer_timeout() -> void:
	can_shoot = true

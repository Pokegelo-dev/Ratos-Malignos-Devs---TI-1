extends Area3D

signal player_entered

var arrow

func _ready() -> void:
	$CollisionShape3D.set_deferred("disabled",true)

func unlock() -> void:
	$CollisionShape3D.set_deferred("disabled",false)

func _on_body_entered(body: Node3D) -> void:
	print("player")
	if(body.is_in_group("player")):
		player_entered.emit()

func show_arrow() -> void:
	if arrow:
		return
	arrow = DoorArrow.new()
	arrow.target = self
	get_tree().get_first_node_in_group("player").add_child(arrow)

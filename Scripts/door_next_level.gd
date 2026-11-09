extends Area3D

signal player_entered

func _ready() -> void:
	$CollisionShape3D.set_deferred("disabled",true)

func _on_body_entered(body: Node3D) -> void:
	if(body.is_in_group("player")):
		player_entered.emit()

func unlock() -> void:
	$CollisionShape3D.set_deferred("disabled",false)
	var x = Vector3(0,1,0)
	$MeshInstance3D.rotate(x,-90)

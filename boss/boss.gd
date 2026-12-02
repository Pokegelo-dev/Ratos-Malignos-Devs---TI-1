class_name Boss
extends Area3D

var target:Vector3
var area:int
var PlayerVida:int = 3

@export var esquerda:AnimationPlayer 
@export var direita:AnimationPlayer 

func _ready() -> void:
	$ModelosMaoBoss/AnimationPlayer.play("DefaultMaoEsquerda")
	$ModelosMaoBoss2/AnimationPlayer.play("DefaultMao")
	
func follow() -> void:
	$ModelosMaoBoss2.look_at(-target)
	
func shooting():
	$ModelosMaoBoss2/Marker3D.shoot()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		PlayerVida -= 1

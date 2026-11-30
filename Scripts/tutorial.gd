extends Node3D

func  _ready() -> void:
	$AeroEnemy.speed = 0
func _on_visible_on_screen_notifier_3d_screen_entered() -> void:
	$enemy_presentation.start(1.5)
	$AnimationPlayer.play("enemy_presentation")

func _on_enemy_presentation_timeout() -> void:
	$CanvasLayer/Control/Label.visible = true
	$Pintor.SPEED = 0
	$Timer.start(3)

func _on_timer_timeout() -> void:
	$Pintor.SPEED = 5
	$AnimationPlayer.play_backwards("enemy_presentation")
	$AeroEnemy.speed = 3
	$AeroEnemy.muzzle = $AeroEnemy/LookPivot/Muzzle

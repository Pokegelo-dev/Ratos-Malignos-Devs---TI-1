extends Node3D

var alvo = 0

func _process(delta: float) -> void:
	if not $MeshInstance3D3/AnimationPlayer.is_playing():
		if Input.is_action_just_pressed("ui_right"):
			if alvo == 0:
				$MeshInstance3D3/AnimationPlayer.play("anime1")
			if alvo == 1:
				$MeshInstance3D3/AnimationPlayer.play("anime2")
			if alvo == 2:
				$MeshInstance3D3/AnimationPlayer.play("anime3")
			alvo += 1
			if alvo > 2:
				alvo = 0
				
		if Input.is_action_just_pressed("ui_left"):
			if alvo == 0:
				$MeshInstance3D3/AnimationPlayer.play("anime4")
			if alvo == 2:
				$MeshInstance3D3/AnimationPlayer.play("anime5")
			if alvo == 1:
				$MeshInstance3D3/AnimationPlayer.play("anime6")
			alvo -=1
			if alvo < 0:
				alvo = 2


func _on_button_pressed() -> void:
	if not $MeshInstance3D3/AnimationPlayer.is_playing():
		if alvo == 0:
			$MeshInstance3D3/AnimationPlayer.play("anime4")
		if alvo == 2:
			$MeshInstance3D3/AnimationPlayer.play("anime5")
		if alvo == 1:
			$MeshInstance3D3/AnimationPlayer.play("anime6")
		alvo -=1
		if alvo < 0:
			alvo = 2


func _on_button_2_pressed() -> void:
	if not $MeshInstance3D3/AnimationPlayer.is_playing():
			if alvo == 0:
				$MeshInstance3D3/AnimationPlayer.play("anime1")
			if alvo == 1:
				$MeshInstance3D3/AnimationPlayer.play("anime2")
			if alvo == 2:
				$MeshInstance3D3/AnimationPlayer.play("anime3")
			alvo += 1
			if alvo > 2:
				alvo = 0

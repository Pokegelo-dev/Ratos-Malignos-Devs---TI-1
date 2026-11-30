extends Node3D

var alvo = 0

func _process(delta: float) -> void:
	if not $options/MeshInstance3D3/AnimationPlayer.is_playing():
		if Input.is_action_just_pressed("ui_right"):
			if alvo == 0:
				$options/MeshInstance3D3/AnimationPlayer.play("iniciar>creditos")
			if alvo == 1:
				$options/MeshInstance3D3/AnimationPlayer.play("creditos>tutorial")
			if alvo == 2:
				$options/MeshInstance3D3/AnimationPlayer.play("tutorial>iniciar")
			alvo += 1
			if alvo > 2:
				alvo = 0
				
		if Input.is_action_just_pressed("ui_left"):
			if alvo == 0:
				$options/MeshInstance3D3/AnimationPlayer.play_backwards("tutorial>iniciar")
			if alvo == 2:
				$options/MeshInstance3D3/AnimationPlayer.play_backwards("creditos>tutorial")
			if alvo == 1:
				$options/MeshInstance3D3/AnimationPlayer.play_backwards("iniciar>creditos")
			alvo -=1
			if alvo < 0:
				alvo = 2
	

func _on_button_pressed() -> void:
	if not $options/MeshInstance3D3/AnimationPlayer.is_playing():
		if alvo == 0:
			$options/MeshInstance3D3/AnimationPlayer.play_backwards("tutorial>iniciar")
		if alvo == 2:
			$options/MeshInstance3D3/AnimationPlayer.play_backwards("creditos>tutorial")
		if alvo == 1:
			$options/MeshInstance3D3/AnimationPlayer.play_backwards("iniciar>creditos")
		alvo -=1
		if alvo < 0:
			alvo = 2

func _on_button_2_pressed() -> void:
	if not $options/MeshInstance3D3/AnimationPlayer.is_playing():
			if alvo == 0:
				$options/MeshInstance3D3/AnimationPlayer.play("iniciar>creditos")
			if alvo == 1:
				$options/MeshInstance3D3/AnimationPlayer.play("creditos>tutorial")
			if alvo == 2:
				$options/MeshInstance3D3/AnimationPlayer.play("tutorial>iniciar")
			alvo += 1
			if alvo > 2:
				alvo = 0

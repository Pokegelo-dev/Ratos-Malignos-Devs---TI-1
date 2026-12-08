extends Node

signal keyboard_aim_changed(enabled: bool)

var keyboard_aim_enabled: bool = false:
	set(value):
		if value == keyboard_aim_enabled:
			return
		keyboard_aim_enabled = value
		keyboard_aim_changed.emit(value)

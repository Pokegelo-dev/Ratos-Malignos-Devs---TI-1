extends Node
## Configurações globais do jogo (Autoload "GameSettings").

signal keyboard_aim_changed(enabled: bool)

## Modo "sem mouse": a mira é girada com as setas esquerda/direita.
var keyboard_aim_enabled: bool = false:
	set(value):
		if value == keyboard_aim_enabled:
			return
		keyboard_aim_enabled = value
		keyboard_aim_changed.emit(value)

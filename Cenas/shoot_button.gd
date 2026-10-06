extends Button

func _ready() -> void:
	button_down.connect(func() -> void: Input.action_press("shoot"))
	button_up.connect(func() -> void: Input.action_release("shoot"))

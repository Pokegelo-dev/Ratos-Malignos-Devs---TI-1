extends Button

func _ready() -> void:
	button_down.connect(func() -> void: Input.action_press("scroll_up"))
	button_down.connect(func() -> void: Input.action_release("scroll_up"))

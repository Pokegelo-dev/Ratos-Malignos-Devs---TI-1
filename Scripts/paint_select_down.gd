extends Button

func _ready() -> void:
	button_down.connect(func() -> void: Input.action_press("scroll_down"))
	button_down.connect(func() -> void: Input.action_release("scroll_down"))

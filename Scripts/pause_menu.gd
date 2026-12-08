extends CanvasLayer

const MASTER_BUS: int = 0
const MAIN_MENU_SCENE: String = "res://Cenas/Menu.tscn"

const BLOCKED_SCENES: Array[String] = [
	"res://Cenas/Menu.tscn",
	"res://Cenas/game_over.tscn",
	"res://Cenas/you_won.tscn",
]

@onready var _root: Control = %Root
@onready var _slider: HSlider = %VolumeSlider
@onready var _percent: Label = %VolumePercent
@onready var _keyboard_check: CheckButton = %KeyboardAimCheck
@onready var _keyboard_hint: Label = %KeyboardHint
@onready var _resume_button: Button = %ResumeButton
@onready var _main_menu_button: Button = %MainMenuButton


func _ready() -> void:
	_root.visible = false

	
	var current: float = 0.0
	if not AudioServer.is_bus_mute(MASTER_BUS):
		current = db_to_linear(AudioServer.get_bus_volume_db(MASTER_BUS))
	_slider.value = clampf(current, 0.0, 1.0)
	_update_percent(_slider.value)


	_keyboard_check.button_pressed = GameSettings.keyboard_aim_enabled
	_keyboard_hint.visible = GameSettings.keyboard_aim_enabled

	_slider.value_changed.connect(_on_volume_changed)
	_keyboard_check.toggled.connect(_on_keyboard_aim_toggled)
	_resume_button.pressed.connect(close)
	_main_menu_button.pressed.connect(_on_main_menu_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_cancel"):
		return

	if _root.visible:
		close()
		get_viewport().set_input_as_handled()
	elif _can_open():
		open()
		get_viewport().set_input_as_handled()


func open() -> void:
	_root.visible = true
	get_tree().paused = true
	_resume_button.grab_focus()

func close() -> void:
	$Root/MenuSelectionClick.play()
	await get_tree().create_timer(0.1).timeout
	_root.visible = false
	get_tree().paused = false


func _can_open() -> bool:
	var scene: Node = get_tree().current_scene
	if scene == null:
		return false
	return not BLOCKED_SCENES.has(scene.scene_file_path)


func _on_volume_changed(value: float) -> void:

	AudioServer.set_bus_mute(MASTER_BUS, value <= 0.0)
	AudioServer.set_bus_volume_db(MASTER_BUS, linear_to_db(maxf(value, 0.0001)))
	_update_percent(value)


func _update_percent(value: float) -> void:
	_percent.text = "%d%%" % roundi(value * 100.0)


func _on_keyboard_aim_toggled(pressed: bool) -> void:
	GameSettings.keyboard_aim_enabled = pressed
	_keyboard_hint.visible = pressed


func _on_main_menu_pressed() -> void:
	close() 
	$Root/MenuSelectionClick.play()
	await get_tree().create_timer(0.1).timeout
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)

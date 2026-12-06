class_name PlayerInput
extends Node

signal input_method_changed()

enum InputMethod { KEYBOARD_MOUSE, CONTROLLER, TOUCH, UNKNOWN }

@export var aim_origin: Node3D
## Velocidade de giro da mira no modo "sem mouse" (graus por segundo)
@export var keyboard_aim_speed_deg: float = 150.0
var _aim_line: AimLine
var _aim_vector: Vector2 = Vector2.ZERO
var _cached_aim_rotation: float = 0.0
var input_method: InputMethod = _get_default_input_method(): set = _set_input_method

func _process(delta: float) -> void:
	_process_aim(delta)

func _input(event: InputEvent) -> void:
	var new_method: InputMethod = _get_input_method_from_event(event)
	if new_method == InputMethod.UNKNOWN:
		return
	# Toque no celular (e mouse→touch no editor) também gera mouse sintético.
	# Se sair de TOUCH por causa disso, a HUD some e o joystick para de receber o arraste.
	if input_method == InputMethod.TOUCH and event is InputEventMouse:
		return
	input_method = new_method

func _get_input_method_from_event(event: InputEvent) -> InputMethod:
	# No PC o projeto emula toque a partir do mouse; isso não deve ligar a HUD mobile.
	if _is_touch_event(event) and is_running_on_mobile():
		return InputMethod.TOUCH
	if _is_keyboard_mouse_event(event):
		return InputMethod.KEYBOARD_MOUSE
	if _is_controller_event(event):
		return InputMethod.CONTROLLER
	return InputMethod.UNKNOWN

func _process_aim(delta: float) -> void:
	if _is_keyboard_aim_active():
		_process_keyboard_aim(delta)
		return
	_hide_aim_line()

	var new_aim: Vector2 = _calculate_mouse_aim() if _is_using_mouse() else _get_aim_from_joystick()
	var is_mouse_aim_invalid: bool = _is_using_mouse() && not _is_direction_valid(new_aim)
	if is_mouse_aim_invalid:
		return
	_set_aim(new_aim)

func _is_keyboard_aim_active() -> bool:
	return GameSettings.keyboard_aim_enabled && aim_origin != null && input_method != InputMethod.TOUCH

func _process_keyboard_aim(delta: float) -> void:
	var turn: float = 0.0
	if Input.is_physical_key_pressed(KEY_RIGHT):
		turn += 1.0
	if Input.is_physical_key_pressed(KEY_LEFT):
		turn -= 1.0

	# Seta direita = sentido horário (visto de cima). No Godot, rotation.y positivo
	# gira no sentido anti-horário, por isso o sinal de menos.
	var step: float = turn * deg_to_rad(keyboard_aim_speed_deg) * delta
	_cached_aim_rotation = wrapf(_cached_aim_rotation - step, -PI, PI)
	_aim_vector = Vector2(-sin(_cached_aim_rotation), -cos(_cached_aim_rotation))

	_show_aim_line()

func _show_aim_line() -> void:
	if not is_instance_valid(_aim_line):
		_aim_line = AimLine.new()
		aim_origin.add_child(_aim_line)
	_aim_line.visible = true

func _hide_aim_line() -> void:
	if is_instance_valid(_aim_line):
		_aim_line.visible = false

func get_movement() -> Vector2:
	return Input.get_vector("move_left", "move_right", "move_up", "move_down")
	

func get_aim() -> Vector2:
	return _aim_vector

func get_aim_rotation() -> float:
	return _cached_aim_rotation

func is_shooting() -> bool:
	if not Input.is_action_pressed("shoot"):
		return false
	# "shoot" inclui o botão esquerdo do mouse. No celular o toque vira clique,
	# então trocar tinta / arrastar o joystick também disparava o tiro.
	if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		return true
	var hovered: Control = get_viewport().gui_get_hovered_control()
	return not _is_hud_blocking_mouse_shoot(hovered)

func _is_hud_blocking_mouse_shoot(control: Control) -> bool:
	var current: Node = control
	while current != null:
		if current is VirtualJoystick:
			return true
		if current is BaseButton:
			return current.name != "ShootButton"
		current = current.get_parent()
	return false
	

func _set_aim(new_aim: Vector2) -> void:
	_aim_vector = new_aim

	if _is_direction_valid(new_aim):
		_cached_aim_rotation = _get_rotation_from_direction(new_aim)

func _get_aim_from_joystick() -> Vector2:
	return Input.get_vector("aim_left", "aim_right", "aim_up", "aim_down").normalized()

func _calculate_mouse_aim() -> Vector2:
	var camera: Camera3D = get_viewport().get_camera_3d()
	if camera == null || aim_origin == null:
		return Vector2.ZERO

	var origin: Vector3 = aim_origin.global_position
	var mouse_position: Vector2 = get_viewport().get_mouse_position()
	var aim_plane: Plane = Plane(Vector3.UP, origin)
	var mouse_point_on_plane: Variant = aim_plane.intersects_ray(camera.project_ray_origin(mouse_position), camera.project_ray_normal(mouse_position))
	var is_mouse_outside_plane: bool = mouse_point_on_plane == null
	if is_mouse_outside_plane:
		return Vector2.ZERO

	var offset_from_origin: Vector3 = (mouse_point_on_plane as Vector3) - origin
	return Vector2(offset_from_origin.x, offset_from_origin.z).normalized()

func _is_using_mouse() -> bool:
	return input_method == InputMethod.KEYBOARD_MOUSE

func _is_direction_valid(direction: Vector2) -> bool:
	return direction.is_finite() && !direction.is_zero_approx()

func _get_rotation_from_direction(direction: Vector2) -> float:
	return atan2(-direction.x, -direction.y)

func _is_touch_event(event: InputEvent) -> bool:
	return event is InputEventScreenTouch || event is InputEventScreenDrag

func _is_keyboard_mouse_event(event: InputEvent) -> bool:
	if event is InputEventKey || event is InputEventMouseButton:
		return true
	if event is InputEventMouseMotion:
		return (event as InputEventMouseMotion).relative.length() > 0
	return false

func _is_controller_event(event: InputEvent) -> bool:
	if event is InputEventJoypadButton:
		return true
	if event is InputEventJoypadMotion:
		return abs((event as InputEventJoypadMotion).axis_value) > 0.2
	return false

func _set_input_method(value: InputMethod) -> void:
	
	if value == input_method:
		return

	input_method = value
	input_method_changed.emit()


func _get_default_input_method() -> InputMethod:
	##return InputMethod.TOUCH
	if is_running_on_mobile():
		return InputMethod.TOUCH
	if _has_connected_controller():
		return InputMethod.CONTROLLER
	return InputMethod.KEYBOARD_MOUSE

func is_running_on_mobile() -> bool:
	return OS.has_feature("mobile") || OS.has_feature("web_android") || OS.has_feature("web_ios")

func _has_connected_controller() -> bool:
	return Input.get_connected_joypads().size() > 0

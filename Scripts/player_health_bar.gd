@tool
class_name PlayerHealthBar
extends Control

@export var health_component: PlayerHealthComponent: set = set_health_component
@export var health_color: Color = Color(1.0, 1.0, 1.0, 1.0): set = set_health_color
@export var background_color: Color = Color(0.1, 0.1, 0.1, 1): set = set_background_color
@export var border_color: Color = Color(0, 0, 0, 1): set = set_border_color
@export var border_width: float = 2.0: set = set_border_width

@onready var player_shooter: PlayerShooter = get_parent().get_node("PlayerShooter")

func _ready() -> void:
	resized.connect(queue_redraw)
	set_process(Engine.is_editor_hint())

func _process(_delta: float) -> void:
	queue_redraw()

func set_health_color(value: Color) -> void:
	health_color = value
	queue_redraw()

func set_background_color(value: Color) -> void:
	background_color = value
	queue_redraw()

func set_border_color(value: Color) -> void:
	border_color = value
	queue_redraw()

func set_border_width(value: float) -> void:
	border_width = value
	queue_redraw()

func set_health_component(value: PlayerHealthComponent) -> void:
	_disconnect_health_component()
	health_component = value
	_connect_health_component()
	queue_redraw()

func _connect_health_component() -> void:
	if health_component != null:
		health_component.overload_changed.connect(_on_overload_changed)

func _disconnect_health_component() -> void:
	if health_component != null:
		health_component.overload_changed.disconnect(_on_overload_changed)

func _on_overload_changed(_type: DamageSource.DamageType, _ammount: float) -> void:
	queue_redraw()

func _draw() -> void:
	_draw_background()
	if _can_draw_health():
		var x: float = _draw_health(0.0)
		_draw_overloads(x)
	_draw_border()

func _can_draw_health() -> bool:
	return health_component != null and health_component.max_health > 0

func _draw_background() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), background_color)

func _draw_border() -> void:
	if border_width > 0:
		draw_rect(Rect2(Vector2.ZERO, size), border_color, false, border_width)

func _draw_health(x: float) -> float:
	return _draw_segment(x, _get_ratio(health_component.get_health()), health_color)

func _draw_overloads(x: float) -> float:
	if player_shooter == null:
		return x

	var types = DamageSource.DamageType.values()
	var selected_index = types.find(player_shooter.selected_paint)

	if selected_index != -1:
		var selected_type = types[selected_index]
		types.remove_at(selected_index)
		types.append(selected_type)

	for type: DamageSource.DamageType in types:
		x = _draw_overload(x, type)

	return x

func _draw_overload(x: float, type: DamageSource.DamageType) -> float:
	var ratio: float = _get_ratio(health_component.get_overload(type))
	return _draw_segment(x, ratio, DamageSource.get_damage_color(type))

func _draw_segment(x: float, ratio: float, color: Color) -> float:
	var width: float = _get_segment_width(x, ratio)
	if width <= 0:
		return x
	draw_rect(Rect2(x, 0, width, size.y), color)
	return x + width

func _get_segment_width(x: float, ratio: float) -> float:
	return min(ratio * size.x, size.x - x)

func _get_ratio(value: float) -> float:
	return value / health_component.max_health

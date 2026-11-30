extends Control
@onready var pos
func  _process(delta: float) -> void:
	if $"../..".morreu == true:
		pos = $"../..".ui_pos
		print(pos)
	queue_redraw()
func _draw() -> void:
	if $"../..".morreu == true:
		draw_circle(Vector2(500, 500), 100, Color(0.087, 0.289, 1.0, 1.0))
		

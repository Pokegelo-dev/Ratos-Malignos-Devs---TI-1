extends Node3D

@export var aero: PackedScene
@export var bruto: PackedScene

const STOPPED_WAIT_TIME := 30.0

var was_moving := false
var enemy_presented := false
var enemies_alive := 2
var _tutorial_finished := false
var change_inst = true
@export var door_path: NodePath

func _ready() -> void:
	$Pintor.GameOverScene = "res://Cenas/tutorial.tscn"
	$TimerStopped.wait_time = 5
	$TimerStopped.one_shot = true
	Global.checkpoint = "res://Cenas/tutorial.tscn"
	$"../Snowland".play()
	

func _process(_delta: float) -> void:
	var is_moving: bool = not %PlayerInput.get_movement().is_zero_approx()
	
	if was_moving and not is_moving:
		$TimerStopped.start()
	elif is_moving and not was_moving:
		$TimerStopped.wait_time = STOPPED_WAIT_TIME
		$TimerStopped.stop()
		$CanvasLayer/Control/tutorial_mov_keyboard.visible = false
	was_moving = is_moving
	
	if enemies_alive <= 0 and not _tutorial_finished:
		_tutorial_finished = true
		get_node(door_path).unlock()
		get_node(door_path).show_arrow()
		$"../FaseConcluida".play()

	if $Pintor.primeiro_dano == true and change_inst == true:
		get_tree().paused = true
		$TimerInstructions.start()
		$Pintor/ButtonTutorialChange.visible = true
		$Pintor/TextureRect/LabelExitInstruction2.visible = true
		change_inst = false
		if %PlayerInput.input_method == %PlayerInput.InputMethod.KEYBOARD_MOUSE:
			$CanvasLayer/Control/LabelChangeInstKeyb.visible = true
		else:
			$CanvasLayer/Control/LabelChangeInstMobile.visible = true
	
	if Input.is_action_just_pressed("scroll_up") or Input.is_action_just_pressed("scroll_down"):
		$CanvasLayer/Control/LabelChangeInstKeyb.visible = false
		$CanvasLayer/Control/LabelChangeInstMobile.visible = false
		change_inst = false
		

func _on_visible_on_screen_notifier_3d_screen_entered() -> void:
	if enemy_presented:
		return
	enemy_presented = true
	$enemy_presentation.start(1.5)
	$AnimationPlayer.play("enemy_presentation")

func _on_enemy_presentation_timeout() -> void:
	$CanvasLayer/Control/Button.visible = true
	get_tree().paused = true
	$CanvasLayer/Control/tutorial_tiro.visible = true
	$TimerInstructions.start()
	
  
func _on_button_pressed() -> void:
	$TimerInstructions.stop()
	get_tree().paused = false
	$AnimationPlayer.play_backwards("enemy_presentation")

	_spawn_enemy(aero, $Node3D/aero)
	_spawn_enemy(bruto, $Node3D/bruto)
	  
	$CanvasLayer/Control/tutorial_tiro.visible = false
	$CanvasLayer/Control/Button.visible = false
	$CanvasLayer/Control/LabelExitInstruction.visible = false

func _spawn_enemy(scene: PackedScene, placeholder: Node3D) -> Node3D:
	var enemy := scene.instantiate() as Node3D
	add_child(enemy)
	enemy.global_position = placeholder.global_position
	placeholder.queue_free()

	enemy.tree_exited.connect(_on_enemy_died.bind(scene))
	return enemy

const PAINT_GIVEN := 12.0

func _on_enemy_died(dead_scene: PackedScene) -> void:
	enemies_alive -= 1
	_give_paint_for_survivor(dead_scene)


func _give_paint_for_survivor(dead_scene: PackedScene) -> void:
	var useful: DamageSource.DamageType
	var useless: DamageSource.DamageType
	if dead_scene == aero:

		useful = DamageSource.DamageType.PAINT_BLUE
		useless = DamageSource.DamageType.PAINT_RED
	else:
		useful = DamageSource.DamageType.PAINT_RED
		useless = DamageSource.DamageType.PAINT_BLUE

	var hc: PlayerHealthComponent = %PlayerHealthComponent
	hc.relieve_overload(useless, hc.get_overload(useless))
	var missing := PAINT_GIVEN - hc.get_overload(useful)
	if missing > 0.0:
		hc.overload_paint(useful, missing)

func _on_timer_stopped_timeout() -> void:
	if %PlayerInput.input_method == %PlayerInput.InputMethod.KEYBOARD_MOUSE:
		$CanvasLayer/Control/tutorial_mov_keyboard.visible = true

func _on_timer_instructions_timeout() -> void:
	$CanvasLayer/Control/LabelExitInstruction.visible = true


func _on_button_tutorial_change_pressed() -> void:
	get_tree().paused = false
	$TimerInstructions.stop()
	$Pintor/ButtonTutorialChange.visible = false
	$Pintor/TextureRect/LabelExitInstruction2.visible = false
	$CanvasLayer/Control/LabelExitInstruction.visible = false
	$CanvasLayer/Control/LabelChangeInstKeyb.visible = false
	$CanvasLayer/Control/LabelChangeInstMobile.visible = false
	


func _on_door_next_level_player_entered() -> void:
	get_tree().change_scene_to_file("res://Cenas/fase_1.tscn")

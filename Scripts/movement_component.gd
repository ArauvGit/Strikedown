extends Node2D

signal dash_finished
signal dash_impact_multiplier(multiplier: float)
@onready var parent: CharacterBody2D = get_parent()
@export var SPEED = 300.0
@export var DASH_MULTIPLIER = 1
@export var JUMP_VELOCITY = -400.0

var can_jump: bool = false
var can_land: bool = false
var can_move: bool = false
var can_dash: bool = true
var time_variable: float = 100
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not parent.is_on_floor():
		parent.velocity += parent.get_gravity() * delta
		can_land = true
		can_jump = false
	if parent.is_on_floor() and can_land:
		squish(Vector2(1.2, 0.8))
	parent.move_and_slide()
func squish(squish_value: Vector2):
	can_land = false
	create_tween().tween_property(parent, "scale", squish_value, 0.1)
	await get_tree().create_timer(0.1).timeout
	create_tween().tween_property(parent, "scale", Vector2(1, 1), 0.1)


func trigger(input: Variant) -> void:
	match input:
		var x when x == "game_jump":
			can_jump = true
		var x when x == "game_move_left" or x == "game_move_right":
			can_move = true
		var x when x == "game_dash":
			if can_dash:
				dash()
				can_dash = false
				await dash_finished
				can_dash = true


func movement_direction(vect_dir: Vector2) -> void:
	if vect_dir.x and can_move:
		parent.velocity.x = vect_dir.x * SPEED * DASH_MULTIPLIER
	else:
		parent.velocity.x = move_toward(parent.velocity.x, 0, (SPEED / 10))
	
	if can_jump:
		parent.velocity.y = JUMP_VELOCITY

func dash():
	DASH_MULTIPLIER = 4
	while DASH_MULTIPLIER > 1:
		dash_impact_multiplier.emit(DASH_MULTIPLIER / 1.5)
		printt(DASH_MULTIPLIER, parent.velocity.x)
		DASH_MULTIPLIER /= 1.3
		await get_tree().create_timer(0.1).timeout
	if DASH_MULTIPLIER <= 1:
		dash_finished.emit()

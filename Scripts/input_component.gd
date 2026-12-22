extends Node2D
signal input_pressed(input)
signal direction(vect_dir: Vector2)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	manage_all_directions()

func manage_all_directions():
	var direction_list = [
		"game_move_left",
		"game_move_right",
		"game_jump",
		"game_down"
	]
	var directions = Input.get_vector.callv(direction_list)
	direction.emit(directions)
	
	
func _unhandled_input(event: InputEvent) -> void:
	var custom_actions = InputMap.get_actions().filter(func(action): return action.contains("game"))
	var test_for_event = func(action): return event.is_action_pressed(action)
	if custom_actions.any(test_for_event):
		input_pressed.emit(custom_actions.filter(test_for_event)[0])

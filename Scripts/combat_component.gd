extends Node2D
signal attack(damage: int, direction: Vector2, impact_force: Vector2)

@export var character: CharacterBody2D
@export var attack_1: Node2D
var attacking: bool = false
var directions = Vector2(0, 0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.


func trigger(input: Variant) -> void:
	directions = Input.get_vector(
		"game_move_left",
		"game_move_right",
		"game_up",
		"game_down",
	)
	if directions:
		self.position = Vector2(40, 40) * directions
	else:
		self.position = Vector2(40, 0)
	if not attacking:
		match input:
			var x when x == "game_attack_1":
				attacking = true
				attack_1.toggle_attack()

extends Node2D
signal attack(damage: int)

@export var character: CharacterBody2D
@export var attack_1: Node2D
var attacking: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.


func trigger(input: Variant) -> void:
	if character.velocity:
		position.x = 60 * character.velocity.normalized().x
	else:
		position = Vector2(60, 0) # replace with a flip h check
	if not attacking:
		match input:
			var x when x == "game_attack_1":
				attacking = true
				attack_1.toggle_attack()

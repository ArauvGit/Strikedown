extends CharacterBody2D

@export var max_health: float
@export var health: float
@export var health_bar: ProgressBar
var knocked_back: bool = false

func _physics_process(delta: float) -> void:
	if knocked_back:
		velocity += get_gravity() * delta
	move_and_slide()
func take_damage(damage: int, direction: Vector2):
	position.y -= 50
	knocked_back = true
	print(direction)
	self.velocity = Vector2(200, 200) * direction.normalized()
	health -= damage
	printt(health, max_health)
	health_bar.update_display()

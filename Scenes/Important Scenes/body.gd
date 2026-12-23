extends CharacterBody2D

@export var max_health: float
@export var health: float
@export var health_bar: ProgressBar
var knocked_back: bool = false
var speed_adder = 50

func _physics_process(delta: float) -> void:
	var multiplier = 1
	if knocked_back:
		velocity.x += speed_adder
		speed_adder = move_toward(speed_adder, 0, 5)
		velocity.x = move_toward(velocity.x, 0, 8)
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()
func take_damage(damage: int, direction: Vector2, impact_force: Vector2):
	position.y -= 50
	knocked_back = true
	print(direction)
	self.velocity = Vector2(200, 200) * impact_force * direction.normalized()
	
	health -= damage
	printt(health, max_health)
	health_bar.update_display()

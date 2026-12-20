extends StaticBody2D

@export var max_health: float
@export var health: float
@export var health_bar: ProgressBar

func take_damage(damage: int):
    health -= damage
    printt(health, max_health)
    health_bar.update_display()
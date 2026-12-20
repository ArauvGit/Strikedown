extends ProgressBar
@export var body: Node2D

func _ready() -> void:
	update_display()

func update_display():
	value = (body.health / body.max_health) * 100

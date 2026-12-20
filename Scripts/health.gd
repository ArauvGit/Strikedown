extends ProgressBar
@export var body: Node2D

func _ready() -> void:
	update_display()

func update_display():
	create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT).tween_property(
		self,
		"value",
		(body.health / body.max_health) * 100,
		1
		
	)

extends Node2D
@export var combat_component: Node2D
@export var display: ColorRect
@export var collision_area: Area2D
@export var toggle_time: float


func toggle_attack():
	display.visible = true
	collision_area.monitoring = true
	collision_area.monitorable = true
	await get_tree().create_timer(toggle_time).timeout
	display.visible = false
	collision_area.monitoring = false
	combat_component.attacking = false


func _on_collision_area_body_entered(body: Node2D) -> void:
	combat_component.attack.connect(body.take_damage)
	combat_component.attack.emit(20, combat_component.directions)

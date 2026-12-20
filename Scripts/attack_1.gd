extends Node2D
@export var display: ColorRect # will be changed into a sprite later on
@export var collision_area: Area2D


func toggle_display():
    display.visible = false
func toggle_collision():

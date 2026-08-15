class_name StateBase
extends Node

var animation_name: StringName

func _ready() -> void:
	animation_name = name
	
func enter() -> void:
	pass
	
func exit() -> void:
	pass
	
func process_physics(_delta: float) -> StateBase:
	return self

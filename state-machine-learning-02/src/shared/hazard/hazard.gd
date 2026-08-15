class_name Hazard
extends Area2D

@export var triger_state_name: StringName = &"HURT"


func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		(body as Player).enter_state_by_name(triger_state_name) 

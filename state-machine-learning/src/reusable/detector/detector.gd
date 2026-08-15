class_name Detector
extends Area2D

signal target_spotted(target: Node2D)
signal target_lost(target: Node2D)

@export var target_group: StringName = &"player"

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var left_ray_cast_2d: RayCast2D = $LeftRayCast2D
@onready var right_ray_cast_2d: RayCast2D = $RightRayCast2D

var current_target: Node2D = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group(target_group):
		if left_ray_cast_2d.is_colliding() or right_ray_cast_2d.is_colliding():
			Log.debug("[%s] Detector spotted a body: %s" % [get_parent().name, body.name])
			target_spotted.emit(body)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group(target_group):
		Log.debug("[%s] Detector lost a body: %s" % [get_parent().name, body.name])
		target_lost.emit(body)

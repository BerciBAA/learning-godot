class_name Bullet
extends Area2D

var SPEED: float = 110.0
var bullet_damage: float = 0
var direction: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta


func _on_body_entered(body: Node2D) -> void:
	if body is Enemy:
		(body as Enemy).enemy_damaged.emit(bullet_damage)
		queue_free()


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()

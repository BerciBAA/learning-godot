class_name Enemy
extends CharacterBody2D

signal enemy_damaged(taken_damage: float)

const SPEED: float = 40.0

var health: float = 100.0
var player: Player = null

func _ready() -> void:
	enemy_damaged.connect(_on_damage)

func _physics_process(delta: float) -> void:

	if player != null:
		look_at(player.position)
		velocity = global_position.direction_to(player.position) * SPEED
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func _on_damage(taken_damage: float) -> void:
	health -= taken_damage
	if health <= 0:
		queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		player = body as Player 

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		player = null

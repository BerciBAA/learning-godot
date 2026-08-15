class_name PlayerAttack1State
extends State

var player: Player = null
@export var player_idle_state: PlayerIdleState

func enter() -> void: 
	player = state_machine.get_parent() as Player
	player.animation.play(&"attack1")
	player.hitbox.monitoring = true
	await player.animation.animation_finished
	player.hitbox.monitoring = false
	state_machine.transiton_to(player_idle_state)

func exit() -> void:
	pass

func process_frame(_delta: float) -> void:
	pass
	
func process_physics(_delta: float) -> void:
	pass

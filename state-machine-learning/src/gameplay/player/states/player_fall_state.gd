class_name PlayerFallState
extends State

var player: Player = null
@export var player_idle_state: PlayerIdleState
@export var player_run_state: PlayerRunState
@export var player_attack1_state: PlayerAttack1State


func enter() -> void: 
	player = state_machine.get_parent() as Player
	player.animation.play(&"fall")

func exit() -> void:
	pass

func process_frame(_delta: float) -> void:
	pass
	
func process_physics(delta: float) -> void:
	player.velocity.y += player.gravity * delta
	player.move_and_slide()
	
	if player.is_on_floor():
		if Input.is_action_pressed(&"attack1"):
			state_machine.transiton_to(player_attack1_state)
		elif Input.get_axis(&"left_move", &"rigth_move") != 0:
			state_machine.transiton_to(player_run_state)
		else:
			state_machine.transiton_to(player_idle_state)
		return

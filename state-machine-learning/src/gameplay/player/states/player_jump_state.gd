class_name PlayerJumpState
extends State

const JUMP_FORCE: float = 800.0

var player: Player = null
@export var player_run_state: PlayerRunState
@export var player_fall_state: PlayerFallState


func enter() -> void: 
	player = state_machine.get_parent() as Player
	player.animation.play(&"jump")
	player.velocity.y = -JUMP_FORCE

func exit() -> void:
	pass

func process_frame(_delta: float) -> void:
	pass
	
func process_physics(delta: float) -> void:
	var direction: float = Input.get_axis(&"left_move", &"rigth_move")
	player.animation.flip_h = direction < 0
	player.velocity.x = direction * player_run_state.SPEED 
	
	player.velocity.y += player.gravity * delta  
	player.move_and_slide()
	
	if player.velocity.y >= 0: 	
		state_machine.transiton_to(player_fall_state)
		return

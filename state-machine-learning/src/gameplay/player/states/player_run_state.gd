class_name PlayerRunState
extends State

const SPEED: float = 900.0

var player: Player;
@export var player_idle_state: PlayerIdleState
@export var player_fall_state: PlayerFallState
@export var player_jump_state: PlayerJumpState
@export var player_attack1_state: PlayerAttack1State


func enter() ->void: 
	player = state_machine.get_parent() as Player
	player.animation.play(&"run")
	
func exit() -> void:
	player.animation.stop()

func process_frame(_delta: float) -> void:
	pass
	
func process_physics(_delta: float) -> void:
	if !player.is_on_floor():
		state_machine.transiton_to(player_fall_state)
		return
		
	var direction: float = Input.get_axis(&"left_move", &"rigth_move")
	
	if direction == 0:
		state_machine.transiton_to(player_idle_state)
		return 
		
	if Input.is_action_just_pressed(&"attack1"):
		state_machine.transiton_to(player_attack1_state)
		return
		
	if Input.is_action_pressed(&"jump"):
		state_machine.transiton_to(player_jump_state)
		return
		
	player.animation.flip_h = direction < 0
	
	player.velocity.x = direction * SPEED
	
	player.move_and_slide()

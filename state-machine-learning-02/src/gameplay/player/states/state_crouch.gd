class_name StateCrouch
extends PlayerStateBase


func enter() -> void:
	player.velocity.x = move_toward(player.velocity.x, 0.0, player.speed)

func process_physics(_delta: float) -> StateBase:
	
	if Input.is_action_just_released(&"crouch"):
		return player.get_state(&"IDLE")
	
	return self

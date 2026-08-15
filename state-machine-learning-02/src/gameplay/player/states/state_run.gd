class_name StateRun
extends PlayerStateBase

func process_physics(_delta: float) -> StateBase:
	var direction: float = Input.get_axis(&"move_left", &"move_right")
	player.velocity.x = direction * player.speed

	player.set_facing(direction)
	
	if player.is_on_floor() and Input.is_action_just_pressed(&"roll"):
		return player.get_state(&"ROLL")
		
	if player.is_on_floor() and Input.is_action_just_pressed(&"crouch"):
		return player.get_state(&"CROUCH")
		
	if direction == 0.0:
		return player.get_state(&"IDLE")
	elif Input.is_action_just_pressed(&"jump") and player.is_on_floor():
		return player.get_state(&"JUMP")
	elif not player.is_on_floor():
		return player.get_state(&"FALL")
		
	return self

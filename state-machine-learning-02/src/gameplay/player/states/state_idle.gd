class_name StateIdle
extends PlayerStateBase
	
func process_physics(_delta: float) -> StateBase:
	
	player.velocity.x = move_toward(player.velocity.x, 0.0, player.speed)
	
	var direction: float = Input.get_axis(&"move_left", &"move_right")
	
	if player.is_on_floor() and Input.is_action_just_pressed(&"roll"):
		return player.get_state(&"ROLL")
		
	if Input.is_action_just_pressed(&"crouch"):
		return player.get_state(&"CROUCH")
		
	if direction != 0.0:
		return player.get_state(&"RUN")
	elif Input.is_action_just_pressed(&"jump") and player.is_on_floor():
		return player.get_state(&"JUMP")
	elif not player.is_on_floor():
		return player.get_state(&"FALL")

	return self

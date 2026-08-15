class_name StateFall
extends PlayerStateBase
	
func process_physics(_delta: float) -> StateBase:
	
	var direction: float = Input.get_axis(&"move_left", &"move_right")
	
	player.velocity.x = direction * player.speed
	
	player.set_facing(direction)
	
	if Input.is_action_pressed(&"jump") and player.is_on_floor():
		return player.get_state(&"JUMP")
		
	elif player.is_on_floor():
		return player.get_state(&"IDLE")
	
	return self

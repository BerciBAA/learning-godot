class_name StateJump
extends PlayerStateBase

	
func enter() -> void:
	player.velocity.y = player.jump_velocity
	
func process_physics(_delta: float) -> StateBase:
	
	var direction: float = Input.get_axis(&"move_left", &"ui_right")
	
	player.set_facing(direction)
	
	if direction != 0.0:
		player.velocity.x = direction * player.speed
	
	if player.velocity.y >= 0:
		return player.get_state(&"FALL")
		
	return self

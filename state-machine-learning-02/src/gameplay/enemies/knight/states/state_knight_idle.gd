class_name StateKnightIdle
extends KnightStateBase

func process_physics(_delta: float) -> StateBase:
	knight.velocity.x = move_toward(knight.velocity.x, 0.0, knight.speed)
	
	if knight.target != null:
		var to_target: float = knight.target.position.x - knight.position.x
		if absf(to_target) >= knight.stop_distance or knight.target == null:
			knight.velocity.x = 0.0
			return knight.get_state(&"SPOT")
	
	return self

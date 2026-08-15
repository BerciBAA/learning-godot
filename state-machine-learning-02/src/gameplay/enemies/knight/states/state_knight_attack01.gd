class_name StateKnightAttack01
extends KnightStateBase

func process_physics(_delta: float) -> StateBase:
	var to_target: float = knight.target.position.x - knight.position.x
	var direction: float = sign(to_target)
	
	knight.set_facing(direction)

	if absf(to_target) >= knight.stop_distance or knight.target == null:
		knight.velocity.x = 0.0
		return knight.get_state(&"SPOT")
	
	return self

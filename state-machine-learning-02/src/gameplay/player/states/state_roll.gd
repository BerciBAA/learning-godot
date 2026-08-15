class_name StateRoll
extends PlayerStateBase

@export var roll_duration: float = 0.2

var _timer: float = 0.0

func enter() -> void:
	player.hurt_box.monitoring = false
	_timer = roll_duration
	
func exit() -> void:
	player.hurt_box.monitoring = true
	player.velocity.x = clampf(player.velocity.x, -player.speed, player.speed)
	
func process_physics(delta: float) -> StateBase:
	
	player.velocity.x = player.facing * player.roll_speed
	_timer -= delta
	
	if _timer <= 0:
		var direcation: float = Input.get_axis(&"move_left", &"move_right")
		if direcation != 0.0:
			return player.get_state(&"RUN")
		return player.get_state(&"IDLE")
		
	return self

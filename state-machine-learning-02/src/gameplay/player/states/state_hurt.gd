class_name StateHurt
extends PlayerStateBase

@export var hurt_duratuin: float = 0.6

var _timer: float = 0.0

func enter() -> void:
	_timer = hurt_duratuin
		
func process_physics(_delta: float) -> StateBase:
	
	player.velocity.x = move_toward(player.velocity.x , 0.0, player.speed * 3)
	
	_timer -= _delta
	
	if _timer <= 0.0:
		player.velocity = Vector2.ZERO 
		return player.get_state(&"IDLE")
	
	return self

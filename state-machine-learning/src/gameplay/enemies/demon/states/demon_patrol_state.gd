class_name DemonPatrolState
extends State

var demon: Demon = null
@export var demon_idle_state: DemonIdleState

func enter() -> void: 
	demon = state_machine.get_parent() as Demon
	demon.demon_animation.play(&"patrol")
	demon.demon_end_patrol_timer.timeout.connect(_on_patrol_end)
	demon.demon_end_patrol_timer.start()

func exit() -> void:
	pass

func process_frame(_delta: float) -> void:
	pass
	
func process_physics(_delta: float) -> void:
	demon.velocity.x = -1 * 200
	demon.move_and_slide()

func _on_patrol_end() -> void:
	state_machine.transiton_to(demon_idle_state)

class_name DemonChaseState
extends State

const CHASE_SPEED: float = 850.0

@export var demon_idle_state: DemonIdleState
@export var demon_chase_state: DemonChaseState


var demon: Demon = null
var current_target: Node2D = null

func enter() -> void:
	demon = state_machine.get_parent() as Demon
	Log.debug("[%s] Entered Chase state" % demon.name)
	demon.demon_animation.play(&"walk")
	demon.detector.target_lost.connect(_on_target_lost)
	
func exit() -> void:
	pass
	
func process_frame(_delta: float) -> void:
	pass

func process_physics(_delta: float) -> void:
	if current_target == null:
		state_machine.transiton_to(demon_idle_state)
		return
	
	var direction: Vector2 = demon.global_position.direction_to(current_target.global_position)
	demon.velocity = direction * CHASE_SPEED
	demon.demon_animation.flip_h = direction.x > 0
	
	demon.move_and_slide()
	
	
func _on_target_lost(body: Node2D) -> void:
	print("lost", body.name)

	

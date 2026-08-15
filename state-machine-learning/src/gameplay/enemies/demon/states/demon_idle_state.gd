class_name DemonIdleState
extends State

var demon: Demon = null
@export var demon_patrol_state: DemonPatrolState
@export var demon_chase_state: DemonChaseState


func enter() -> void: 
	demon = state_machine.get_parent() as Demon
	demon.demon_animation.play(&"idle")
	demon.detector.target_spotted.connect(_on_target_spotted)
	
func exit() -> void:
	pass

func process_frame(_delta: float) -> void:
	pass
	
func process_physics(_delta: float) -> void:
	demon.velocity = Vector2(0, 0)
	demon.move_and_slide()
	
func _on_target_spotted(body: Node2D) -> void:
	state_machine.transiton_to(demon_chase_state)

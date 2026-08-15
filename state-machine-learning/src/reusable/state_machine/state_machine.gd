class_name StateMachine
extends Node

@export var initial_state: State
var current_state: State

func _ready() -> void:
	for child in get_children():
		if child is State:
			child.state_machine = self

func _process(delta: float) -> void:
	if current_state:
		current_state.process_frame(delta)
	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.process_physics(delta)

func transiton_to(new_state : State) -> void:
	if not new_state  or new_state == current_state:
		return
	
	current_state.exit()
	current_state = new_state
	current_state.enter()
		
func init() -> void:
	if initial_state != null:
		current_state = initial_state
		current_state.enter()

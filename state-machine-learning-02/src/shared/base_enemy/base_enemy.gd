class_name BaseEnemy
extends BaseCharater

@onready var detector: Area2D = $Detector
@export var stop_distance: float = 50.0
var target: BaseCharater

func _ready() -> void:
	_add_references()

func _add_references() -> void:
	for child: Node in states.get_children():
		if child is KnightStateBase:
			var state: KnightStateBase = child as KnightStateBase
			_states[state.name] = state
			state.knight = self
			
	current_state = get_state(initial_state_name)
	
	if current_state != null:
		current_state.enter()

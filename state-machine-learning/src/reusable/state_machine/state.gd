@abstract
class_name State
extends Node

var state_machine: StateMachine

@abstract func enter() -> void
@abstract func exit() -> void
@abstract func process_frame(delta: float) -> void
@abstract func process_physics(delta: float) -> void 

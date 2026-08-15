class_name BaseCharater
extends CharacterBody2D

@export var initial_state_name: StringName = &"IDLE"
@export var flipped_collision_offset_x: float = 10.0
@export var speed: float = 150.0
@export var jump_velocity: float = -450

@onready var states: Node = $States
@onready var base_collision: CollisionShape2D = $BaseCollision
@onready var base_animation: AnimatedSprite2D = $BaseAnimation
@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var hurt_box: Area2D = $HurtBox

var gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")
var current_state: StateBase
var facing: float = 1.0
var _flippable_nodes: Array[Node2D] = []
var _states: Dictionary[StringName, StateBase] = {}

func _ready() -> void:
	_flippable_nodes = [base_collision, hurt_box]
	_add_references()
	
func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	var next_state: StateBase = current_state.process_physics(delta)
	_change_state(next_state)
	_update_state_visuals()
	move_and_slide()
	
func enter_state_by_name(state_name: StringName) -> void:
	var state: StateBase = get_state(state_name)
	_change_state(state)
	
func get_state(state_name: StringName) -> StateBase: 
	if not _states.has(state_name):
		Log.warrning("No state named '%s' under states. Check the node name!" % state_name)
		return
	return _states[state_name]
	
func set_facing(direction: float) -> void:
	if direction == 0.0:
		return
	facing = sign(direction)
	base_animation.flip_h = facing < 0.0
	for flipable: Node2D in _flippable_nodes:
		if facing > 0.0:
			flipable.position.x = 0.0
		else:
			flipable.position.x = flipped_collision_offset_x
	
func _update_state_visuals() -> void:
	animation.play(current_state.animation_name)
	
func _add_references() -> void:
	for child: Node in states.get_children():
		if child is StateBase:
			var state: StateBase = child as StateBase
			_states[state.name] = state
			state.player = self
			
	current_state = get_state(initial_state_name)
	
	if current_state != null:
		current_state.enter()
		
func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	
func _change_state(new_state: StateBase) -> void:
	if new_state == null or new_state == current_state:
		return
		
	current_state.exit()
	current_state = new_state
	current_state.enter()

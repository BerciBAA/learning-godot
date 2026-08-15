class_name Player
extends CharacterBody2D

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var animation: AnimatedSprite2D = %Animation
@onready var state_machine: StateMachine = $StateMachine
@onready var hitbox: Area2D = %Hitbox

func _ready() -> void:
	state_machine.init()

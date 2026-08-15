class_name Demon
extends CharacterBody2D


@onready var demon_animation: AnimatedSprite2D = %DemonAnimation
@onready var demon_start_patrol_timer: Timer = %DemonStartPatrolTimer
@onready var demon_end_patrol_timer: Timer = %DemonEndPatrolTimer
@onready var state_machine: StateMachine = $StateMachine
@onready var detector: Detector = $Detector


func _ready() -> void:
	state_machine.init()

class_name Player
extends CharacterBody2D

const BULLET_SCENE_UID: String = "uid://cyifnrrfhe5vs"
const SPEED: float = 80.0
const SPRINT_MULITPLIER_VALUE: float = 2.0
const base_damage: float = 10

var fire_rate: float = 0.2
var damage_multiplier: float = 10

@onready var firerate_timer: Timer = $FirerateTimer
@onready var marker_2d: Marker2D = $Marker2D

func _ready() -> void:
	firerate_timer.wait_time = fire_rate
	firerate_timer.one_shot = true

func _process(_delta: float) -> void:
	
	if Input.is_action_pressed(&"shoot") and firerate_timer.is_stopped():
		_init_shoot()
		firerate_timer.start()
		
	look_at(get_global_mouse_position())
	
		
func _physics_process(_delta: float) -> void:
	var input_direction: Vector2 = Input.get_vector(&"move_left", &"move_right", &"move_up", &"move_down" ) 
	
	var speed_multiplier: float = 1.0 if not Input.is_action_pressed(&"sprint") else SPRINT_MULITPLIER_VALUE
	velocity = input_direction * SPEED * speed_multiplier
	
	move_and_slide()

func _init_shoot() -> void:
	var bullet_scene: PackedScene = ResourceLoader.load(BULLET_SCENE_UID) as PackedScene
	if bullet_scene == null:
		push_error("Could not load bullet sceen: " + BULLET_SCENE_UID)
		return
		
	var bullet_instance: Bullet = bullet_scene.instantiate() as Bullet
	if bullet_instance == null:
		push_error("Loaded debug overlay does not extent Bullet: " + BULLET_SCENE_UID)
		return
	
	_setup_bullet_instance(bullet_instance)
	
	get_parent().add_child(bullet_instance)
	
func _setup_bullet_instance(bullet_instance: Bullet) -> void:
	bullet_instance.bullet_damage = base_damage * damage_multiplier
	bullet_instance.position = marker_2d.global_position
	bullet_instance.direction = global_position.direction_to(get_global_mouse_position())
	bullet_instance.look_at(get_global_mouse_position())

class_name MainGame
extends Node

const TEST_LEVEL_01_SCENE_UID: String = "uid://dgw3ulemagg53"
const PLAYER_SCENE_UID: String = "uid://bigvgw00r5sfg"
const DEBUG_OVERLAY_SCENE_UID: String = "uid://pcrb3fa0u6pp"

var player: Player = null

var _current_level: BaseLevel = null

@onready var level_root: Node2D = %LevelRoot
@onready var entity_root: Node2D  = %EntityRoot
@onready var effect_root: Node2D  = %EffectRoot

@onready var hud_root: Control = %HudRoot
@onready var pause_root: Control  = %PauseRoot
@onready var transition_root: Control  = %TransitionRoot
@onready var debug_root: Control = %DebugRoot


func _ready() -> void:
	_init_player()
	_init_debug_overlayer()
	load_level(TEST_LEVEL_01_SCENE_UID)
	

func load_level(level_scene: String) -> void:
	if _current_level != null:
		_current_level.queue_free()
		_current_level = null
	
	await get_tree().process_frame
	
	var new_level_scene: PackedScene = ResourceLoader.load(level_scene) as PackedScene
	if new_level_scene == null:
		push_error("Could not load new level scene: " + level_scene)
		return
	
	var new_level_instance: BaseLevel = new_level_scene.instantiate() as BaseLevel
	if new_level_instance == null:
		push_error("Loaded new level scene not intherited from BaseLevel")
		return
		
	level_root.add_child(new_level_instance)
	
func _init_player() -> void:
	var player_scene: PackedScene = ResourceLoader.load(PLAYER_SCENE_UID) as PackedScene
	if player_scene == null:
		push_error("Could not load player scene: " + PLAYER_SCENE_UID)
		return
		
	var player_instance: Player = player_scene.instantiate() as Player
	if player_instance == null:
		push_error("Loaded player does not extent Player: " + PLAYER_SCENE_UID)
		return
		
	entity_root.add_child(player_instance)

func _init_debug_overlayer() -> void:
	var debug_overlay_scene: PackedScene = ResourceLoader.load(DEBUG_OVERLAY_SCENE_UID) as PackedScene
	
	if debug_overlay_scene == null:
		push_error("Could not load debug overlay scene: " + DEBUG_OVERLAY_SCENE_UID)
		return
		
	var debug_overlay_instance: DebugOverlay = debug_overlay_scene.instantiate() as DebugOverlay
	if debug_overlay_instance == null:
		push_error("Loaded debug overlay does not extent DebugOverlay: " + DEBUG_OVERLAY_SCENE_UID)
		return
		
	debug_root.add_child(debug_overlay_instance)

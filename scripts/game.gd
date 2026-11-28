class_name Game
extends Node
# Main entry point for the game.
# Responsible for setting up world layers and coordinating high-level systems.

# FUTURE (main menu): Load test level for prototype.
const PLAYER: String = "uid://chp014skvw74j"
const TEST_LEVEL: String = "uid://biptsbswsi3sd"

var player: Player = null
var _current_level: BaseLevel = null

# Game world root nodes.
@onready var level_root: Node2D = %LevelRoot
@onready var entity_root: Node2D = %EntityRoot

# UI root nodes (FUTURE).
@onready var hud_root: Control = %HUDRoot
@onready var pause_root: Control = %PauseRoot
@onready var transition_root: Control = %TransitionRoot

func _ready() -> void:
	_init_player()
	
	load_level(TEST_LEVEL)
	

# Instantiates the player and adds them to the entity layer.
func _init_player() -> void:
	# Load the player scene as a PackedScene resource
	var player_scene: PackedScene = ResourceLoader.load(PLAYER) as PackedScene
	# Handle a load error.
	if player_scene == null:
		push_error("Could not load player scene: " + PLAYER)
		return

	# Instantiate the player scene into a player variable.
	player = player_scene.instantiate() as Player
	# Handle a DNE or extension error.
	if player == null:
		push_error("Loaded player scene DNE or does not extend Player: " + PLAYER)
		return

	# Add the scene as a child of the entity root
	entity_root.add_child(player)

# Called for loading a level scene.
# NOTE: Inputed level must extend BaseLevel
func load_level(level_scene: String) -> void:
	# Make sure level is called during idle time.
	_deferred_load_level.call_deferred(level_scene)

func _deferred_load_level(level_scene_uid: String) -> void:
	if _current_level != null:
		_current_level.queue_free()
		_current_level = null

	# Allow the old level to finish processing before freeing it up.
	await get_tree().process_frame

	var new_level_packed: PackedScene =\
		ResourceLoader.load(level_scene_uid, "PackedScene") as PackedScene
	if new_level_packed == null:
		push_error("Could not load level scene as a packed scene " + level_scene_uid)
		return

	var new_level: Node = new_level_packed.instantiate()

	if not new_level:
		push_error("Could not instantiate new level " + level_scene_uid)
		return
	
	if not new_level is BaseLevel:
		new_level.free()
		push_error("Loaded level is not of type BaseLavel " + level_scene_uid)
		return
	
	_current_level  = new_level as BaseLevel
	level_root.add_child(_current_level)
	
	await get_tree().process_frame
	_place_player_at_level_spawn()
	_setup_level_camera()

# Finds the default spawn location in currently loaded level and places the player at that position
func _place_player_at_level_spawn() -> void:
	if player == null:
		push_error("Cannot place player into level, because player is null")
		return
	if _current_level == null:
		push_error("Cannot place player into level, because level is null")
		return

	player.global_position = _current_level.get_default_player_spawn()

func _setup_level_camera() -> void:
	if player == null:
		push_error("Cannot setup camera, because player is null")
		return
	if _current_level == null:
		push_error("Cannot setup camera, because level is null")
		return

	var level_camera: Camera2D = _current_level.get_player_camera()
	if level_camera == null:
		push_error("Cannot setup camera, because camera is null")
		return

	level_camera.target = player

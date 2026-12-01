class_name Game
extends Node

const SETTINGS_PATH = "res://scripts/settings.json"

@onready var menus_root: Control = $MenusRoot
static var instance: Game
var current_scene: Node = null

var settings: Dictionary = load_settings(SETTINGS_PATH)

func _enter_tree() -> void:
	instance = self
	set_screen_mode(settings.get("screen mode", 0))
	set_volume(settings.get("volume", 1.0))
	set_mutted(settings.get("muted", false))

## Load the main menu when the game starts.
func _ready() -> void:
	load_scene("res://scenes/menus/main_menu.tscn")

func load_scene(scene_path: String) -> void:
	if current_scene != null:
		current_scene.queue_free()

	var packed: PackedScene = load(scene_path)
	current_scene = packed.instantiate()
	menus_root.add_child(current_scene)

## Get the current settings from the json file.
func load_settings(file_path: String) -> Dictionary:
	# Check to see if file exists.
	if not FileAccess.file_exists(file_path):
		return {}

	# Check to see if file is readable.
	var file: FileAccess = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		push_error("Could not load file at file path " + file_path)
		return {}

	# Turn file into usable dictionary and close it.
	var parsed = JSON.parse_string(file.get_as_text())
	file.close()

	if parsed is Dictionary:
		return parsed
	return {}

func set_screen_mode(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)

func set_volume(value: float) -> void:
	settings["volume"] = value

func set_mutted(toggled_on: bool) -> void:
	settings["muted"] = toggled_on

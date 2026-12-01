class_name Game
extends Node

@onready var menus_root: Control = $MenusRoot
static var instance: Game
var current_scene: Node = null

func _enter_tree() -> void:
	instance = self

## Load the main menu when the game starts.
func _ready() -> void:
	load_scene("res://scenes/menus/main_menu.tscn")

func load_scene(scene_path: String) -> void:
	if current_scene != null:
		current_scene.queue_free()

	var packed: PackedScene = load(scene_path)
	current_scene = packed.instantiate()
	menus_root.add_child(current_scene)

@abstract
class_name BaseLevel
extends Node2D
# Abstract class for levels

# Provides default global position for players to be placed in level.
@abstract func get_default_player_spawn() -> Vector2

# FUTURE (camera): This should be moved out of level into canera system/manager
# Provides the camera used in the level.
@abstract func get_player_camera() -> Camera2D

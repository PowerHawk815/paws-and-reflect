extends BaseLevel

# PLACEHOLDER: This script and corresponding scene only exist to provide a level for the project foundation
# This is not intended as an example of a completed level scene or script.

# FUTURE (level): Replace with actual level implimentation.

@onready var player_spawn_maker: PlayerSpawn = $Entities/PlayerSpawn

@onready var player_camera: Camera2D = $Entities/PlayerCamera

func get_default_player_spawn() -> Vector2:
	return player_spawn_maker.global_position
	
func get_player_camera() -> Camera2D:
	return player_camera

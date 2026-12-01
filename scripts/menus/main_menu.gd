extends Control

## Start the game.
func _on_play_pressed() -> void:
	pass # Replace with function body.

## Select a level.
func _on_level_select_pressed() -> void:
	pass # Replace with function body.

## Open the options menu.
func _on_options_pressed() -> void:
	Game.instance.load_scene("res://scenes/menus/options_menu.tscn")

## Quit the game.
func _on_quit_pressed() -> void:
	get_tree().quit()

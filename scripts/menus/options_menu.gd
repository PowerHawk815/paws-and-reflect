extends Control

# TODO: Set "res://scripts/menus" to "user://"
const SETTINGS_PATH: String = "res://scripts/menus/settings.json"

@onready var screen_mode_options: OptionButton = %ScreenModeOptions
@onready var mute: CheckBox = %Mute
@onready var volume_slider: HSlider = %VolumeSlider

## Sync the values to their respective UI elements.
func _ready() -> void:
	var settings: Dictionary = load_settings(SETTINGS_PATH)

	screen_mode_options.select(settings.get("screen mode", 0))
	volume_slider.value = settings.get("volume", 1.0)
	mute.button_pressed = settings.get("muted", false)

## Get the current settings from the json file.
func load_settings(file_path: String) -> Dictionary:
	# Check to see if file exists.
	if not FileAccess.file_exists(file_path):
		push_error("Could not load at file path " + file_path)
		return {}

	# Check to see if file is readable.
	var file: FileAccess = FileAccess.open(file_path, FileAccess.READ)
	if file == null:
		push_error("Could not load file at file path " + file_path)
		return {}

	# Turn file into usable dictionary and close it.
	var settings = JSON.parse_string(file.get_as_text())
	file.close()

	if settings is Dictionary:
		return settings
	return {}

## Save the current settings to the json file.
func save_settings(file_path: String) -> void:
	var file: FileAccess = FileAccess.open(file_path, FileAccess.WRITE)

	# Check to see if file was opened or created.
	if file == null:
		push_error("Could not save file to file path " + file_path)
		return

	var settings: Dictionary = {
		"screen mode": screen_mode_options.selected,
		"muted": mute.button_pressed,
		"volume": volume_slider.value
	}

	# Store the strings in the file with tab spacing for easy reading, and close it.
	file.store_string(JSON.stringify(settings, "\t"))
	file.close()

## Change to fullscreen/windowed (fill when screen is figured out).
func _on_screen_mode_options_item_selected(index: int) -> void:
	pass

## Control the audio (fill when audio is figured out).
func _on_volume_slider_value_changed(value: float) -> void:
	pass # Replace with function body.

## Mute the audio (fill when audio is figured out).
func _on_mute_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.

## Go back to the main menu.
func _on_back_pressed() -> void:
	save_settings(SETTINGS_PATH)
	Game.instance.load_scene("res://scenes/menus/main_menu.tscn")

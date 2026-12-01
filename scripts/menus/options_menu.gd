extends Control


@onready var screen_mode_options: OptionButton = %ScreenModeOptions
@onready var mute: CheckBox = %Mute
@onready var volume_slider: HSlider = %VolumeSlider


## Sync the values to their respective UI elements.
func _ready() -> void:
	screen_mode_options.selected = Game.instance.settings.get("screen mode", 0)
	volume_slider.value = Game.instance.settings.get("volume", 1.0)
	mute.button_pressed = Game.instance.settings.get("muted", false)
	Game.instance.set_screen_mode(screen_mode_options.selected)
	Game.instance.set_volume(volume_slider.value)
	Game.instance.set_mutted(mute.button_pressed)

## Save the current settings to the json file.
func save_settings(file_path: String) -> void:
	var file: FileAccess = FileAccess.open(file_path, FileAccess.WRITE)

	# Check to see if file was opened or created.
	if file == null:
		push_error("Could not save file to file path " + file_path)
		return

	var parsed: Dictionary = {
		"screen mode": screen_mode_options.selected,
		"muted": mute.button_pressed,
		"volume": volume_slider.value
	}

	# Store the strings in the file with tab spacing for easy reading, and close it.
	file.store_string(JSON.stringify(parsed, "\t"))
	file.close()

## Change to fullscreen/windowed (fill when screen is figured out).
func _on_screen_mode_options_item_selected(index: int) -> void:
	Game.instance.set_screen_mode(index)
	Game.instance.settings["screen mode"] = index

## Control the audio (fill when audio is figured out).
func _on_volume_slider_value_changed(value: float) -> void:
	Game.instance.set_volume(value)
	Game.instance.settings["volume"] = value

## Mute the audio (fill when audio is figured out).
func _on_mute_toggled(toggled_on: bool) -> void:
	Game.instance.set_mutted(toggled_on)
	Game.instance.settings["muted"] = toggled_on

## Go back to the main menu.
func _on_back_pressed() -> void:
	save_settings(Game.SETTINGS_PATH)
	Game.instance.load_scene("res://scenes/menus/main_menu.tscn")

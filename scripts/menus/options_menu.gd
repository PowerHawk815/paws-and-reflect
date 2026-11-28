extends Control


func _on_screen_mode_options_item_selected(index: int) -> void:
	pass # Replace with function body.


func _on_volume_slider_value_changed(value: float) -> void:
	pass # Replace with function body.


func _on_mute_toggled(toggled_on: bool) -> void:
	pass # Replace with function body.


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")

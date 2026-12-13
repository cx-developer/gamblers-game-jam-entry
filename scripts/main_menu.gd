extends Control

@export_file("*.tscn") var game_scene_path: String = "res://scenes/test_level.tscn"

func _on_startbutton_pressed() -> void:
	get_tree().change_scene_to_file(game_scene_path)

func _on_exitbutton_pressed() -> void:
	get_tree().quit()

extends Control

@onready var show_info = false

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/music_info.tscn")

func _on_show_music_pressed() -> void:
	Options.show_info = not Options.show_info


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/main_menu.tscn")

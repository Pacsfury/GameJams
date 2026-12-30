extends Control

@onready var play: Button = $VBoxContainer/play
@onready var options: Button = $VBoxContainer/options
@onready var quit: Button = $VBoxContainer/quit
@onready var music: AudioStreamPlayer = $music

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music.play()

func _on_play_pressed() -> void:
	music.stop()
	get_tree().change_scene_to_file("res://SCENES/game.tscn")

func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://SCENES/options.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_play_mouse_entered() -> void:
	play.global_position.x = 70


func _on_play_mouse_exited() -> void:
	play.global_position.x = 30


func _on_options_mouse_entered() -> void:
	options.global_position.x = 70


func _on_options_mouse_exited() -> void:
	options.global_position.x = 30


func _on_quit_mouse_entered() -> void:
	quit.global_position.x = 70

func _on_quit_mouse_exited() -> void:
	quit.global_position.x = 30

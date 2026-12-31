extends Node2D

func _ready():
	get_tree().scene_changed.connect(_on_scene_changed)

func _on_scene_changed():
	var scene = get_tree().current_scene
	if scene.scene_file_path == "res://SCENES/game.tscn" and Options.show_info:
		var info = scene.get_node_or_null("Music")
		var button = info.get_node("Button")
		if info == null: return
		var mapman = scene.get_node("mapManager")
		if mapman.getMap() == 0:
			button.text = "Mars\nGustav Holst"
		elif mapman.getMap() == 1:
			button.text = "Jupiter\nGustav Holst"
		info.visible = true
		await get_tree().create_timer(5.0).timeout
		info.visible = false
	elif scene.scene_file_path == "res://SCENES/game.tscn" and not Options.show_info:
		var info = scene.get_node_or_null("Music")
		var button = info.get_node("Button")
		button.visible = false

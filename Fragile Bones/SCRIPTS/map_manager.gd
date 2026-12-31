extends Node

var level := 0
@onready var maps: Node = $maps
@onready var defdeath: Area2D = $maps/Default/DefaultDeath
@onready var win: Area2D = $maps/Default/Win

var levels: Array = [
	"Default",
	"Aether",
]

func setMap(idx: int):
	for i in maps.get_children():
		i.visible = (i.name == levels[idx])
		var music = i.get_node("music")
		if i.name == levels[idx]:
			music.play()
		else:
			music.stop()   
		
func getMap():
	return level

func _ready() -> void:
	setMap(0)


func _on_default_death_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("player"):
		body.die()


func _on_win_body_entered(body: CharacterBody2D) -> void:
	body.restart()
	setMap(1)

extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var player = %Player

func _on_area_2d_body_entered(_body: Node2D) -> void:
	if sprite.frame < 6 and sprite.frame > 1:
		player.die()

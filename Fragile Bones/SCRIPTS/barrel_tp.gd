extends Node2D

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if body.is_in_group("player") and body.can_teleport:
		body.can_teleport = false
		body.velocity = Vector2.ZERO

		var nearest_tp: Node2D = null
		var nearest_dist: float = INF

		for tp in get_tree().get_nodes_in_group("barrel_tp"):
			if tp == self:
				continue

			var dist := body.global_position.distance_to(tp.global_position)

			if dist < nearest_dist:
				nearest_dist = dist
				nearest_tp = tp

		if nearest_tp:
			var original_scale = body.scale

			var tween = create_tween()
			tween.set_parallel(true)

			tween.tween_property(
				body,
				"global_position",
				global_position,
				0.35
			).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)

			tween.tween_property(
				body,
				"scale",
				Vector2.ZERO,
				0.35
			).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)

			await tween.finished

			body.global_position = nearest_tp.get_node("AnimatedSprite2D").global_position
			body.velocity = Vector2.ZERO

			var exit_tween = create_tween()
			exit_tween.tween_property(
				body,
				"scale",
				original_scale,
				0.4
			).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

			await exit_tween.finished

			body.can_teleport = true
			
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.can_teleport = true   

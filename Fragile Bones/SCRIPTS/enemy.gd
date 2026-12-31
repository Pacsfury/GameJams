extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var floor_checker: RayCast2D = $RayCast2D

const SPEED = 100.0
const JUMP_VELOCITY = -400.0
const ATTACK_COOLDOWN = 2.0

var direction: int = 1 # 1 = right, -1 = left
var player_in_range: Node2D = null
var is_dead: bool = false
var attack_timer: float = 0.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if is_dead:
		velocity.x = 0
		move_and_slide()
		return

	if player_in_range != null:
		velocity.x = 0
		var player_sprite = player_in_range.get_node_or_null("AnimatedSprite2D")
		
		if player_sprite and player_sprite.animation == "sword":
			die()
			return
			
		attack_timer -= delta
		if attack_timer <= 0.0:
			attack()
			attack_timer = ATTACK_COOLDOWN
	else:
		patrol()

	move_and_slide()


func patrol() -> void:
	if is_on_wall() or (is_on_floor() and not floor_checker.is_colliding()):
		turn_around()

	velocity.x = direction * SPEED
	
	if sprite.animation != "walk" and not (sprite.animation == "attack" and sprite.is_playing()):
		sprite.play("walk")


func turn_around() -> void:
	direction *= -1
	sprite.flip_h = (direction == -1)
	floor_checker.position.x = abs(floor_checker.position.x) * direction


func attack() -> void:
	sprite.play("attack")
	if player_in_range.has_method("lose_live"):
		player_in_range.lose_live()


func die() -> void:
	is_dead = true
	sprite.play("die")
	await sprite.animation_finished
	self.visible = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = body
		attack_timer = 2.0


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player_in_range:
		player_in_range = null
		attack_timer = 0.0

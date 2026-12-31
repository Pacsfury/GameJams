extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var cam: Camera2D = $Camera2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const JUMP_SHAKE = 0.06
const DOUBLE_JUMP_SHAKE = 0.10
const LAND_SHAKE = 0.18
const SWORD_SHAKE = 0.20
const DASH_SHAKE = 0.12

const DASH_SPEED = 850.0
const DASH_DURATION = 0.15
const DASH_COOLDOWN = 0.5

const GHOST_INTERVAL = 0.025
const GHOST_FADE_TIME = 0.25

var jump_count := 0
var swinging := false
var can_teleport := true

var lives: int = 3

var was_on_floor := false

var is_dashing := false
var can_dash := true
var dash_timer := 0.0
var dash_cooldown_timer := 0.0
var dash_direction := 1.0

var ghost_timer := 0.0


func _ready() -> void:
	sprite.play("idle")
	was_on_floor = is_on_floor()

func lose_live() -> void:
	lives -= 1
	if lives < 1: die()

func _physics_process(delta: float) -> void:
	if not can_dash:
		dash_cooldown_timer -= delta

		if dash_cooldown_timer <= 0:
			can_dash = true

	if not is_on_floor() and not is_dashing:
		velocity += get_gravity() * delta

	var direction := Input.get_axis("a", "d")

	if Input.is_action_just_pressed("dash") and can_dash and not swinging:
		is_dashing = true
		can_dash = false
		dash_timer = DASH_DURATION
		dash_cooldown_timer = DASH_COOLDOWN
		ghost_timer = 0.0

		if direction != 0:
			dash_direction = direction
		else:
			dash_direction = -1.0 if sprite.flip_h else 1.0

		velocity = Vector2(dash_direction * DASH_SPEED, 0)
		cam.add_trauma(DASH_SHAKE)

	if is_dashing:
		dash_timer -= delta
		velocity = Vector2(-dash_direction * DASH_SPEED, 0)

		ghost_timer -= delta

		if ghost_timer <= 0:
			spawn_ghost()
			ghost_timer = GHOST_INTERVAL

		if dash_timer <= 0:
			is_dashing = false

	else:
		if Input.is_action_just_pressed("space") and jump_count < 2:
			jump_count += 1
			velocity.y = JUMP_VELOCITY

			if jump_count == 1:
				cam.add_trauma(JUMP_SHAKE)
			else:
				cam.add_trauma(DOUBLE_JUMP_SHAKE)

		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		if Input.is_action_just_pressed("x") and is_on_floor() and not swinging:
			_play_sword()
			cam.add_trauma(SWORD_SHAKE)

	if not swinging:
		if is_dashing:
			sprite.play("walk")
		elif direction != 0:
			sprite.play("walk")
		else:
			sprite.play("idle")

	if direction != 0 and not is_dashing:
		sprite.flip_h = direction > 0

	move_and_slide()

	if is_on_floor():
		if not was_on_floor:
			cam.add_trauma(LAND_SHAKE)

		jump_count = 0

	was_on_floor = is_on_floor()


func spawn_ghost() -> void:
	var ghost := Sprite2D.new()

	ghost.texture = sprite.sprite_frames.get_frame_texture(
		sprite.animation,
		sprite.frame
	)

	if ghost.texture == null:
		ghost.queue_free()
		return

	ghost.global_position = sprite.global_position
	ghost.global_rotation = sprite.global_rotation
	ghost.scale = sprite.global_scale
	ghost.flip_h = sprite.flip_h
	ghost.z_index = sprite.z_index - 1

	ghost.modulate = Color(0.5, 0.8, 1.0, 0.5)

	get_tree().current_scene.add_child(ghost)

	var tween := create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, GHOST_FADE_TIME)
	tween.tween_callback(ghost.queue_free)


func _play_sword() -> void:
	swinging = true
	sprite.play("sword")
	await sprite.animation_finished
	swinging = false


func die() -> void:
	get_tree().reload_current_scene()


func restart() -> void:
	global_position = Vector2(-497, -73)

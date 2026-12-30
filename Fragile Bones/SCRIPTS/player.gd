extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var jump_count := 0
var swinging := false

var can_teleport := true

func _ready() -> void:
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("space"):
		if jump_count < 1:
			jump_count += 1
			velocity.y = JUMP_VELOCITY
		if is_on_floor():
			jump_count = 0
			velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("a", "d")

	if not swinging:
		sprite.play("walk" if direction != 0 else "idle")

	sprite.flip_h = (direction != -1)

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if Input.is_action_just_pressed("x") and is_on_floor() and not swinging:
		_play_sword()

	move_and_slide()

func _play_sword() -> void:
	swinging = true
	sprite.play("sword")
	await sprite.animation_finished
	swinging = false   

func die():
	get_tree().reload_current_scene()
	
func restart():
	global_position = Vector2(-497, -73)

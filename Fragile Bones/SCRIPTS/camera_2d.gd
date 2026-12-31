extends Camera2D

@export var decay: float = 0.8
@export var max_offset: Vector2 = Vector2(5, 5)
@export var max_roll: float = 0.02
@export var noise: FastNoiseLite

var noise_y: float = 0.0
var trauma: float = 0.0
var trauma_power: int = 2

func _ready() -> void:
	randomize()

	noise = FastNoiseLite.new()
	noise.seed = randi()
	noise.frequency = 0.1

func add_trauma(amount: float) -> void:
	trauma = min(trauma + amount, 1.0)

func _process(delta: float) -> void:
	if trauma > 0:
		trauma = max(trauma - decay * delta, 0.0)
		_shake(delta)
	else:
		offset = Vector2.ZERO
		rotation = 0.0

func _shake(delta: float) -> void:
	var amount: float = pow(trauma, trauma_power)

	noise_y += 60.0 * delta

	rotation = max_roll * amount * noise.get_noise_2d(noise_y, 0.0)

	offset.x = max_offset.x * amount * noise.get_noise_2d(noise_y, 100.0)

	offset.y = max_offset.y * amount * noise.get_noise_2d(noise_y, 200.0)

extends Area2D

@export var bob_amplitude: float = 0.0
@export var bob_speed: float = 2.0

var speed: float = 250.0
var _base_y: float = 0.0
var _time: float = 0.0

# Called when the node enters the scene tree for the first time.
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()

func _ready() -> void:
	_base_y = position.y
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	position.x -= speed * delta
	if bob_amplitude > 0.0:
		_time += delta
		position.y = _base_y + sin(_time * bob_speed) * bob_amplitude
	if global_position.x < -200.0:
		queue_free()

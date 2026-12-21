class_name Player
extends CharacterBody2D

signal died


@export var buoyancy: float = -700.0
@export var dive_impulse: float = 320.0
@export var max_up_speed: float = -350.0
@export var max_down_speed: float = 450.0

const BLOOP_SOUND := preload("res://sfx/bloop_click.wav")
var bloop_player := AudioStreamPlayer.new()

var is_dead: bool = false

func _ready():
	bloop_player.stream = BLOOP_SOUND
	add_child(bloop_player)

func _unhandled_input(event: InputEvent) -> void:
	if is_dead:
		return
	if event.is_action_pressed("swim_down") and not event.is_echo():
		velocity.y = dive_impulse
		bloop_player.play()

func _physics_process(delta: float) -> void:
	if is_dead:
		return

	velocity.y += buoyancy * delta
	velocity.y = clampf(velocity.y, max_up_speed, max_down_speed)
	move_and_slide()

	# Pitch nose up when floating, down when diving.
	rotation = clampf(velocity.y / 600.0, -0.5, 0.5)

func die() -> void:
	if is_dead:
		return
	is_dead = true
	velocity = Vector2.ZERO
	died.emit()

func reset(start_pos: Vector2) -> void:
	is_dead = false
	global_position = start_pos
	velocity = Vector2.ZERO
	rotation = 0.0

extends Node2D

signal score_changed(meters: int)
signal game_over(final_meters: int)

const BOMB_SCENE := preload("res://scenes/obstacles/bomb.tscn")
const JELLY_SCENE := preload("res://scenes/obstacles/jellyfish.tscn")
const DEBRIS_SCENE := preload("res://scenes/obstacles/debris.tscn")

const DEATH_SOUND := preload("res://sfx/thud1.mp3")

var death_player := AudioStreamPlayer.new()

@export var auto_start: bool = true
@export var base_speed: float = 250.0
@export var pixels_per_meter: float = 25.0

@onready var player: Player = $Player
@onready var obstacles: Node2D = $Obstacles
@onready var spawn_timer: Timer = $SpawnTimer
@onready var gui: Node2D = $GUI

var _start_pos: Vector2
var _distance: float = 0.0
var _last_score: int = -1
var _playing: bool = false

func _ready() -> void:
	_start_pos = player.global_position
	player.died.connect(_on_player_died)
	spawn_timer.timeout.connect(_spawn_obstacle)
	score_changed.connect(gui._on_score_update)
	game_over.connect(gui._on_game_over)
	gui.game_over.get_node("Restart").pressed.connect(_restart)
	
	death_player.stream = DEATH_SOUND
	add_child(death_player)
	
	if auto_start:
		start_game()
	else:
		player.set_physics_process(false)
		
func _restart():
	start_game()

#tomboldebug nanti dihapus pls
func _unhandled_key_input(event: InputEvent) -> void:
	if auto_start and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_R:
		start_game()

func start_game() -> void:
	for child in obstacles.get_children():
		child.queue_free()

	_distance = 0.0
	_last_score = 0
	_playing = true
	player.reset(_start_pos)
	player.set_physics_process(true)
	score_changed.emit(0)
	_update_spawn_interval()
	spawn_timer.start()

func _process(delta: float) -> void:
	if not _playing:
		return

	var speed := _current_speed()
	_distance += (speed * delta) / pixels_per_meter
	var meters := int(_distance)
	if meters != _last_score:
		_last_score = meters
		score_changed.emit(meters)
		_update_spawn_interval()

	var view_h := get_viewport_rect().size.y
	if player.global_position.y < 24.0 or player.global_position.y > view_h - 24.0:
		player.die()

func _current_speed() -> float:
	if _distance >= 1000.0:
		return base_speed * 1.45
	if _distance >= 500.0:
		return base_speed * 1.30
	if _distance >= 200.0:
		return base_speed * 1.15
	return base_speed

func _update_spawn_interval() -> void:
	if _distance >= 1000.0:
		spawn_timer.wait_time = 0.85
	elif _distance >= 500.0:
		spawn_timer.wait_time = 1.1
	elif _distance >= 200.0:
		spawn_timer.wait_time = 1.4
	else:
		spawn_timer.wait_time = 1.8

func _spawn_obstacle() -> void:
	var pool: Array[PackedScene] = [BOMB_SCENE]
	if _distance >= 200.0:
		pool.append(JELLY_SCENE)
	if _distance >= 500.0:
		pool.append(DEBRIS_SCENE)

	var obs = pool.pick_random().instantiate()
	var view_size := get_viewport_rect().size
	obs.position = Vector2(view_size.x + 80.0, randf_range(70.0, view_size.y - 70.0))
	obs.speed = _current_speed()
	obstacles.add_child(obs)

func _on_player_died() -> void:
	_playing = false
	spawn_timer.stop()
	for child in obstacles.get_children():
		child.set_physics_process(false)
	print("Game Over! Jarak: %d m" % int(_distance))
	death_player.play()
	if int(_distance) > GameManager.best_distance:
		GameManager.best_distance = int(_distance)
		GameManager.save_game()
	game_over.emit(int(_distance))

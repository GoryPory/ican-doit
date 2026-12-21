extends Node

const MENU_BGM := preload("res://sfx/ikan_do_it (menu).mp3")
const LEVEL_BGM := preload("res://sfx/ikan_do_it (loop).mp3")

var player := AudioStreamPlayer.new()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	player.volume_db = -10.0
	add_child(player)

func play_menu() -> void:
	_play(MENU_BGM)

func play_level() -> void:
	_play(LEVEL_BGM)

func _play(stream: AudioStream) -> void:
	if player.stream == stream and player.playing:
		return  # already playing, so don't restart it
	player.stream = stream
	player.play()

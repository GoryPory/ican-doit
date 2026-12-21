extends Node

const LEVEL := "res://scenes/level.tscn"
const MAIN := "res://scenes/main.tscn"

const SAVE_PATH := "user://save.cfg"
	
const BGM := preload("res://sfx/underwater_ambience.mp3")
const HOVER_SOUND := preload("res://sfx/button_click_hover.wav")
const CLICK_SOUND := preload("res://sfx/button_click.wav")

var bgm_player := AudioStreamPlayer.new()
var hover_player := AudioStreamPlayer.new()
var click_player := AudioStreamPlayer.new()	

var best_distance := 0
var volume := 1.0

func _ready():
	bgm_player.stream = BGM
	hover_player.stream = HOVER_SOUND
	click_player.stream = CLICK_SOUND
	for player in [bgm_player, hover_player, click_player]:
		player.process_mode = Node.PROCESS_MODE_ALWAYS  # works while paused
		add_child(player)
	get_tree().node_added.connect(_on_node_added)
	
	load_game()
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(volume))
	
	bgm_player.autoplay = true
	bgm_player.play()
	
	get_tree().node_added.connect(_on_node_added)

	# hook buttons that were loaded before this line ran
	for button in get_tree().root.find_children("*", "BaseButton", true, false):
		_on_node_added(button)

func start_game():
	Music.play_level()
	_change_scene(LEVEL)
	
func go_to_menu():
	_change_scene(MAIN)
	Music.play_menu()
	
func _change_scene(path: String) -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(path)

func _on_node_added(node: Node) -> void:
	if node is BaseButton and not node.has_meta("has_sounds"):
		node.set_meta("has_sounds", true)
		node.mouse_entered.connect(_on_mouse_entered.bind(node))
		node.mouse_exited.connect(_on_mouse_exited.bind(node))
		node.pressed.connect(_on_pressed)

func _on_mouse_entered(button: BaseButton) -> void:
	if not button.disabled:
		hover_player.play()
		button.modulate = Color(1.1, 1.1, 1.1)  # 10% brighter

func _on_mouse_exited(button: BaseButton) -> void:
	button.modulate = Color.WHITE  # back to normal

func _on_pressed() -> void:
	click_player.play()

func save_game() -> void:
	var config := ConfigFile.new()
	config.set_value("game", "best_distance", best_distance)
	config.set_value("settings", "volume", volume)
	config.save(SAVE_PATH)

func load_game() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return  # no save yet
	best_distance = config.get_value("game", "best_distance", 0)
	volume = config.get_value("settings", "volume", 1.0)

extends Node

const LEVEL := "res://scenes/level.tscn"
const MAIN := "res://scenes/main.tscn"
	
const BGM := preload("res://sfx/underwater_ambience.mp3")
const HOVER_SOUND := preload("res://sfx/button_click_hover.wav")
const CLICK_SOUND := preload("res://sfx/button_click.wav")

var bgm_player := AudioStreamPlayer.new()
var hover_player := AudioStreamPlayer.new()
var click_player := AudioStreamPlayer.new()	

func _ready():
	bgm_player.stream = BGM
	hover_player.stream = HOVER_SOUND
	click_player.stream = CLICK_SOUND
	for player in [bgm_player, hover_player, click_player]:
		player.process_mode = Node.PROCESS_MODE_ALWAYS  # works while paused
		add_child(player)
	get_tree().node_added.connect(_on_node_added)
	bgm_player.autoplay = true
	bgm_player.play()

func start_game():
	_change_scene(LEVEL)
	
func go_to_menu():
	_change_scene(MAIN)
	
func _change_scene(path: String) -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(path)

func _on_node_added(node: Node) -> void:
	if node is BaseButton and not node.has_meta("has_sounds"):
		node.set_meta("has_sounds", true)
		node.mouse_entered.connect(_on_mouse_entered.bind(node))
		node.pressed.connect(_on_pressed)

func _on_mouse_entered(button: BaseButton) -> void:
	if not button.disabled:
		hover_player.play()

func _on_pressed() -> void:
	click_player.play()

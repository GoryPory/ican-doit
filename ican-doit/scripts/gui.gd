extends Node2D

@onready var pause: Node2D = $Pause
@onready var game_over: Node2D = $GameOver
@onready var pause_button: Button = $PauseButton
@onready var score_display: RichTextLabel = $ScoreDisplay

#signal back_to_main_menu

var is_paused = false
var current_score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause.hide()
	game_over.hide()
	pause.get_node("Resume").pressed.connect(_on_resume_pressed)
	#pause.get_node("MainMenu").pressed.connect(_on_main_menu_pressed)
	pause.get_node("MainMenu").pressed.connect(_on_back_pressed)
	score_display.position.x = get_viewport_rect().size.x/2 - 300
	score_display.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_button.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS
	pause_button.focus_mode = Control.FOCUS_NONE
	pause.get_node("Resume").focus_mode = Control.FOCUS_NONE
	game_over.get_node("Restart").pressed.connect(restart)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func restart():
	pause.hide()
	pause_button.show()
	is_paused = false
	get_tree().paused = false
	score_display.show()
	game_over.hide()

func _on_pause_button_pressed() -> void:
	pause.show()
	pause_button.hide()
	is_paused = true
	score_display.hide()
	get_tree().paused = true
	

func _on_resume_pressed():
	pause.hide()
	pause_button.show()
	is_paused = false
	score_display.show()
	get_tree().paused = false
	
#func _on_main_menu_pressed():
	#back_to_main_menu.emit()

func _on_back_pressed():
	get_tree().paused = false
	get_tree().get_root().get_node("GameManager").go_to_menu()

func _on_score_update(meters: int):
	current_score = meters
	score_display.text = str(current_score)
	
func _on_game_over(distance: int):
	pause_button.hide()
	score_display.hide()
	current_score = distance
	game_over.get_node("Info").text = "Game Over!

Score: " + str(current_score) + "
Highscore: " + str(GameManager.best_distance)
	game_over.show()
	

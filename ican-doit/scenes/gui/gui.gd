extends Node2D

@onready var pause: Node2D = $Pause
@onready var pause_button: Button = $PauseButton
@onready var score_display: RichTextLabel = $ScoreDisplay

var is_paused = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pause.hide()
	pause.get_node("Resume").pressed.connect(_on_resume_pressed)
	pause.get_node("MainMenu").pressed.connect(_on_main_menu_pressed)
	score_display.position.x = get_viewport_rect().size.x/2 - 300

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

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
	
func _on_main_menu_pressed():
	pass

func _on_score_update(meters: int):
	score_display.text = str(meters)

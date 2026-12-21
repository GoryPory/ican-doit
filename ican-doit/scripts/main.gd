extends Node2D

@onready var title: Sprite2D = $Title
@onready var start_btn: Button = $Start
@onready var credits_btn: Button = $Credits
@onready var credits_panel: Panel = $CreditsPanel

func _ready() -> void:
	start_btn.pressed.connect(GameManager.start_game)
	credits_btn.pressed.connect(_set_credits_open.bind(true))
	credits_panel.get_node("Close").pressed.connect(_set_credits_open.bind(false))
	_set_credits_open(false)
	Music.play_menu()

func _set_credits_open(open: bool) -> void:
	credits_panel.visible = open
	title.visible = not open
	start_btn.visible = not open
	credits_btn.visible = not open

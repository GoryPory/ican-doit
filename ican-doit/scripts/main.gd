extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("Start").pressed.connect(GameManager.start_game)
	print("hi there")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

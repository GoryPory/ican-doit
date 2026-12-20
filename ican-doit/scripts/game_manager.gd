extends Node

const LEVEL := preload("res://scenes/level.tscn")
const MAIN := preload("res://scenes/main.tscn")

@onready var main: Node2D = $Main

func _ready():
	main.get_node("Start").pressed.connect(_on_game_start)
	
func _on_game_start():
	var start_level = LEVEL.instantiate()
	add_child(start_level)
	main.set_process(false)
	main.hide()
	
func _back_to_main_menu():
	get_node("Level").queue_free()
	main.set_process(true)
	main.show()

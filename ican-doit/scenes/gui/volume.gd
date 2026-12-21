extends HSlider

@onready var bus := AudioServer.get_bus_index("Master")

func _ready() -> void:
	value = db_to_linear(AudioServer.get_bus_volume_db(bus))  # show current volume
	value_changed.connect(_on_value_changed)

func _on_value_changed(new_value: float) -> void:
	AudioServer.set_bus_volume_db(bus, linear_to_db(new_value))
	GameManager.volume = new_value
	GameManager.save_game()

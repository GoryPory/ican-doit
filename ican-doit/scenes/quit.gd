extends Button

func _ready() -> void:
	if OS.has_feature("web"):
		hide()
		return
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	get_tree().quit()

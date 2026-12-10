extends CanvasLayer

@onready var ui: Control = $UI
@onready var close_button: Button = $UI/CompPanel/VBoxContainer/CloseButton

func _ready() -> void:
	layer = 10
	ui.hide()
	close_button.pressed.connect(close_computer)


func open_computer() -> void:
	ui.show()


func close_computer() -> void:
	ui.hide()

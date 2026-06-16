extends Node2D



func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

@onready var player = $MultiplayerChar1
@onready var text = $MultiplayerChar1/UI/GridContainer/LineEdit
func _on_ui_gui_input(event: InputEvent) -> void:
	player.setName(text.text)

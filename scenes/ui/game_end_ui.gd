extends MarginContainer


@onready var label: Label = $PanelContainer/MarginContainer/VBoxContainer/Label
@onready var button: Button = $PanelContainer/MarginContainer/VBoxContainer/Button

var game_finished: bool = false


func _ready() -> void:
	GameManager.game_win.connect(on_game_win)
	GameManager.game_over.connect(on_game_over)
	button.pressed.connect(on_exit_button_pressed)
	
	visible = false
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _input(event: InputEvent) -> void:
	if game_finished:
		return
	if event.is_action_pressed("escape"):
		label.text = "Restart Battle"
		visible = !visible
		mouse_filter = Control.MOUSE_FILTER_STOP if visible else Control.MOUSE_FILTER_IGNORE


func on_game_win() -> void:
	label.text = "Victory"
	visible = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	game_finished = true


func on_game_over() -> void:
	label.text = "Defeat"
	visible = true
	mouse_filter = Control.MOUSE_FILTER_STOP
	game_finished = true


func on_exit_button_pressed() -> void:
	GameManager.restart_battle()
	get_tree().reload_current_scene()

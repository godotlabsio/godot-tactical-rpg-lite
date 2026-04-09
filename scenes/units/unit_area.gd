extends Area2D


signal unit_selected()

func _ready() -> void:
	input_event.connect(on_input_event)


func on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("left_mouse_click"):
		unit_selected.emit()

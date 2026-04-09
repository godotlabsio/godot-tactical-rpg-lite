extends MarginContainer
class_name UnitActionsUI


@export var action_button_scene: PackedScene

@onready var action_container: HBoxContainer = $MarginContainer/ActionContainer

var selected_unit: Unit

func _ready() -> void:
	PlayerActionManager.unit_selected.connect(on_unit_selected)


func on_unit_selected(unit: Unit) -> void:
	if selected_unit == unit:
		return
	selected_unit = unit
	update_unit_actions_ui()


func update_unit_actions_ui() -> void:
	if selected_unit == null:
		return

	for node in action_container.get_children():
		node.queue_free()

	add_action_button(selected_unit.actions_manager.get_action("move_action"))
	add_action_button(selected_unit.actions_manager.get_action("basic_attack"))


func add_action_button(action: BaseAction) -> void:
	if action == null:
		return
	var action_button: ActionCardUI = action_button_scene.instantiate()
	action_container.add_child(action_button)
	action_button.set_up(action)

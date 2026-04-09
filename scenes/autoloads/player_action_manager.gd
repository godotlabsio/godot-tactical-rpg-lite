extends Node


signal unit_selected(unit: Unit)


var is_performing_action: bool = false
var selected_action: BaseAction
var selected_unit: Unit


func set_selected_unit(unit: Unit) -> void:
	if is_performing_action:
		return
	if unit == null:
		clear_selection()
		return
	if selected_unit == unit or unit.is_enemy:
		return
		
	selected_unit = unit
	unit_selected.emit(selected_unit)
	# Default to movement when a player unit is selected.
	set_selected_action(unit.actions_manager.get_action("move_action"))


func set_selected_action(action: BaseAction) -> void:
	if is_performing_action:
		return
	if action == null:
		selected_action = null
		GridManager.grid_visualizer.clear_highlights()
		return
	if selected_action == action:
		return
	
	selected_action = action
	GridManager.grid_visualizer.show_grids(selected_action.get_action_grids(), selected_action.grid_color)


func clear_selection() -> void:
	selected_action = null
	selected_unit = null
	GridManager.grid_visualizer.clear_highlights()


func try_perform_selected_action() -> void:
	if is_performing_action:
		return
	if selected_action == null:
		return
	var target_grid_position: Vector2i = GridManager.grid_service.get_mouse_grid_position()
	if not selected_action.get_action_grids().has(target_grid_position):
		return
	if selected_unit.current_action_points < selected_action.action_point_cost:
		return
	
	is_performing_action = true
	selected_action.start_action(target_grid_position, on_action_finished)


func on_action_finished() -> void:
	is_performing_action = false
	if GameManager.battle_session != null:
		GameManager.battle_session.evaluate_battle_state()

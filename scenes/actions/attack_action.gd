extends BaseAction
class_name AttackAction


@export var damage_amount: int = 5

func create_execution(target_grid_position: Vector2i) -> ActionExecution:
	var execution := super.create_execution(target_grid_position)
	execution.target_world_position = GridManager.grid_service.get_world_position(target_grid_position)
	execution.affected_cells = get_affected_cells(target_grid_position)
	execution.action_request = create_action_request(execution)
	return execution


func create_action_request(execution: ActionExecution) -> ActionRequest:
	var request := ActionRequest.new()
	request.attacker = unit
	request.action = self
	request.target_cell = execution.target_grid_position
	request.target_cells = execution.affected_cells.duplicate()
	request.damage_amount = unit.get_attack_power(damage_amount)
	return request


func get_affected_cells(target_grid_position: Vector2i) -> Array[Vector2i]:
	return [target_grid_position]


func execute(execution: ActionExecution) -> void:
	face_target(execution.target_grid_position)
	play_attack_presentation(execution)


func play_attack_presentation(execution: ActionExecution) -> void:
	apply_execution_impact(execution)
	finish_action()


func apply_execution_impact(execution: ActionExecution) -> void:
	if execution.action_request == null:
		return
	var combat_result := CombatResolver.resolve(execution.action_request)
	CombatResolver.apply_result(combat_result)

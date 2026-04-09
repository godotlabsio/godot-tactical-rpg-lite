extends Node

@export var unit: Unit


func think() -> AiDecision:
	return try_perform_attack_action(unit.actions_manager.get_action("basic_attack"))


func try_perform_attack_action(attack_action: BaseAction) -> AiDecision:
	if attack_action == null:
		return null
	if unit.current_action_points < attack_action.action_point_cost:
		return null

	var targets: Array[Unit] = get_targets_in_grids(attack_action.get_action_grids())
	if targets.is_empty():
		return null

	var target := get_nearest_target(targets)
	if target == null:
		return null

	var decision := AiDecision.new()
	decision.actor = unit
	decision.chosen_action = attack_action
	decision.target_cell = target.grid_position
	decision.target_units = [target]
	decision.score = 1
	return decision


func get_targets_in_grids(grids: Array[Vector2i]) -> Array[Unit]:
	var targets: Array[Unit] = []
	for grid in grids:
		if GridManager.grid_service.is_grid_occupied(grid):
			var occupant = GridManager.grid_service.get_grid_occupied(grid)
			if occupant != null and not occupant.is_enemy:
				targets.append(occupant)
	return targets


func get_nearest_target(targets: Array[Unit]) -> Unit:
	var nearest_target: Unit
	var nearest_distance := INF
	for target: Unit in targets:
		var distance: int = abs(target.grid_position.x - unit.grid_position.x) + abs(target.grid_position.y - unit.grid_position.y)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_target = target
	return nearest_target

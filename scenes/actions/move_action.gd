extends BaseAction
class_name MoveAction


var path: Array[Vector2]
var move_speed: float = 100


func execute(execution: ActionExecution) -> void:
	path = get_nav_world_path_from_unit(execution.target_grid_position)
	
	# Reserve the destination immediately so another unit cannot step into it mid-move.
	GridManager.grid_service.set_grid_walkable(unit.grid_position, true)
	GridManager.grid_service.set_grid_occupied(unit.grid_position, null)
	GridManager.grid_service.set_grid_walkable(execution.target_grid_position, false)
	GridManager.grid_service.set_grid_occupied(execution.target_grid_position, unit)
	
	unit.animated_sprite_2d.play("run")


func move(target_global_position: Vector2, delta: float) -> void:
	if unit.global_position.x > target_global_position.x:
		unit.animated_sprite_2d.scale = Vector2(-1, 1)
	if unit.global_position.x < target_global_position.x:
		unit.animated_sprite_2d.scale = Vector2(1, 1)
	unit.global_position = unit.global_position.move_toward(target_global_position, move_speed * delta)


func _process(delta: float) -> void:
	if not is_active:
		return
	if path and not path.is_empty():
		move(path[0], delta)
		if unit.global_position == path[0]:
			path.remove_at(0)
			GridManager.grid_visualizer.show_grids(PlayerActionManager.selected_action.get_action_grids(), PlayerActionManager.selected_action.grid_color)
	else:
		unit.animated_sprite_2d.play("idle")
		finish_action()


func get_nav_grid_path_from_unit(target_grid_position: Vector2i, start_grid_position: Vector2i = unit.grid_position) -> Array[Vector2i]:
	var start_was_walkable := GridManager.grid_service.is_grid_walkable(start_grid_position)
	# Temporarily free the acting unit's current cell while planning the path.
	if not start_was_walkable:
		GridManager.grid_service.set_grid_walkable(start_grid_position, true)

	var grid_path := GridManager.grid_service.get_nav_grid_path(start_grid_position, target_grid_position)

	if not start_was_walkable:
		GridManager.grid_service.set_grid_walkable(start_grid_position, false)

	return grid_path


func get_nav_world_path_from_unit(target_grid_position: Vector2i, start_grid_position: Vector2i = unit.grid_position) -> Array[Vector2]:
	var grid_path := get_nav_grid_path_from_unit(target_grid_position, start_grid_position)
	var world_path: Array[Vector2] = []
	for grid_position in grid_path:
		world_path.append(GridManager.grid_service.get_world_position(grid_position))
	return world_path


func get_action_grids(unit_grid: Vector2i = unit.grid_position) -> Array[Vector2i]:
	var results: Array[Vector2i] = []
	var max_length = 3
	
	for i in range(-max_length, max_length + 1):
		for j in range(-max_length, max_length + 1):
			if i == 0 and j == 0:
				continue
			var potential_grid: Vector2i = unit_grid + Vector2i(i, j)
			var grid_path = get_nav_grid_path_from_unit(potential_grid, unit_grid)
			var length = GridManager.grid_service.get_grid_path_length(grid_path)
			if length <= max_length and length > 0 and GridManager.grid_service.is_grid_walkable(potential_grid):
				results.append(potential_grid)
	
	return results

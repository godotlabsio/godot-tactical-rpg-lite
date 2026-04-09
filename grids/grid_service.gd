extends RefCounted
class_name GridService


var nav_layer: NavLayer


func get_grid_position(world_position: Vector2) -> Vector2i:
	return nav_layer.local_to_map(nav_layer.to_local(world_position))


func get_world_position(grid_position: Vector2i) -> Vector2:
	return nav_layer.to_global(nav_layer.map_to_local(grid_position))


func get_mouse_world_position() -> Vector2:
	return nav_layer.get_global_mouse_position()


func get_mouse_grid_position() -> Vector2i:
	return get_grid_position(get_mouse_world_position())


func get_nav_grid_path(start_grid_position: Vector2i, end_grid_position: Vector2i) -> Array[Vector2i]:
	if not is_valid_grid(start_grid_position) or not is_valid_grid(end_grid_position):
		return []
	return nav_layer.a_star.get_id_path(start_grid_position, end_grid_position)


func get_nav_world_path(start_grid_position: Vector2i, end_grid_position: Vector2i) -> Array[Vector2]:
	var grid_path := get_nav_grid_path(start_grid_position, end_grid_position)
	var world_path: Array[Vector2] = []
	for grid_position in grid_path:
		var world_position = get_world_position(grid_position)
		world_path.append(world_position)

	return world_path


func get_grid_path_length(grid_path: Array[Vector2i]) -> float:
	if grid_path.size() <= 1:
		return 0
	var length: float = 0
	for i in range(1, grid_path.size()):
		if grid_path[i - 1].x != grid_path[i].x and grid_path[i - 1].y != grid_path[i].y:
			length += 1.4
		else:
			length += 1
	return length


func is_valid_grid(grid_position: Vector2i) -> bool:
	return nav_layer != null and nav_layer.grid_data_dict.has(grid_position)


func is_grid_walkable(grid_position: Vector2i) -> bool:
	return is_valid_grid(grid_position) and nav_layer.grid_data_dict[grid_position].walkable


func set_grid_walkable(grid_position: Vector2i, walkable: bool) -> void:
	if not is_valid_grid(grid_position):
		return

	nav_layer.grid_data_dict[grid_position].walkable = walkable
	nav_layer.a_star.set_point_solid(grid_position, !walkable)


func is_grid_occupied(grid_position: Vector2i) -> bool:
	return is_valid_grid(grid_position) and nav_layer.grid_data_dict[grid_position].is_occupied_by_unit()


func get_grid_occupied(grid_position: Vector2i) -> Unit:
	if not is_valid_grid(grid_position):
		return null
	return nav_layer.grid_data_dict[grid_position].occupied_unit


func set_grid_occupied(grid_position: Vector2i, unit: Unit) -> void:
	if not is_valid_grid(grid_position):
		return
	nav_layer.grid_data_dict[grid_position].occupied_unit = unit

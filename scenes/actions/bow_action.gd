extends AttackAction


@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@export var bow_scene: PackedScene


func play_attack_presentation(execution: ActionExecution) -> void:
	var bow: Bow = bow_scene.instantiate()
	unit.weapon_slot.add_child(bow)
	bow.set_up(
		execution,
		Callable(self, "apply_execution_impact").bind(execution),
		Callable(self, "finish_action")
	)
	audio_stream_player.play()


func get_action_grids(unit_grid: Vector2i = unit.grid_position) -> Array[Vector2i]:
	var results: Array[Vector2i] = []
	var max_range: int = 3
	
	for i in range(-max_range, max_range + 1):
		if i == 0:
			continue
		var potential_grid: Vector2i = unit_grid + Vector2i(i, 0)
		if is_valid_action_grid(unit_grid, potential_grid):
			results.append(potential_grid)
		
		potential_grid = unit_grid + Vector2i(0, i)
		if is_valid_action_grid(unit_grid, potential_grid):
			results.append(potential_grid)
	
	return results


func is_valid_action_grid(unit_grid: Vector2i, grid_position: Vector2i) -> bool:
	if is_obstacle(grid_position):
		return false
	if is_occupied_by_ally(grid_position):
		return false
	if hit_obstacle(unit_grid, grid_position):
		return false
	return true

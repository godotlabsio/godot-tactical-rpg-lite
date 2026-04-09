extends AttackAction

@export var sword_scene: PackedScene
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func play_attack_presentation(execution: ActionExecution) -> void:
	var sword: Sword = sword_scene.instantiate()
	unit.weapon_slot.add_child(sword)
	sword.set_up(
		execution,
		Callable(self, "apply_execution_impact").bind(execution),
		Callable(self, "finish_action")
	)
	
	audio_stream_player.play()


func get_action_grids(unit_grid: Vector2i = unit.grid_position) -> Array[Vector2i]:
	var results: Array[Vector2i] = []
	var radius = 1
	for i in range(-radius, radius + 1):
		for j in range(-radius, radius + 1):
			if i == 0 and j == 0:
				continue
			var potential_grid: Vector2i = unit_grid + Vector2i(i, j)
			if is_obstacle(potential_grid):
				continue
			if is_occupied_by_ally(potential_grid):
				continue
			results.append(potential_grid)
			
	return results

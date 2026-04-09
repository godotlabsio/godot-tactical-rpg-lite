extends Node
class_name BaseAction


@export var action_id: String
@export var action_name: String
@export var action_icon: Texture2D
@export var grid_color: Color = Color.WHITE
@export var action_point_cost: int = 1

var unit: Unit
var is_active: bool = false
var on_action_finished: Callable


func _ready() -> void:
	unit = owner


func start_action(target_grid_position: Vector2i, on_action_finished: Callable) -> void:
	is_active = true
	self.on_action_finished = on_action_finished
	unit.current_action_points -= action_point_cost
	var execution := create_execution(target_grid_position)
	execute(execution)
	
func create_execution(target_grid_position: Vector2i) -> ActionExecution:
	var execution := ActionExecution.new()
	execution.action = self
	execution.actor = unit
	execution.target_grid_position = target_grid_position
	return execution


func execute(execution: ActionExecution) -> void:
	finish_action()


func finish_action() -> void:
	is_active = false
	on_action_finished.call()


func get_action_grids(unit_grid: Vector2i = unit.grid_position) -> Array[Vector2i]:
	return []
	
	
func face_target(target_grid_position: Vector2i) -> void:
	if target_grid_position.x > unit.grid_position.x:
		unit.animated_sprite_2d.scale = Vector2(1, 1)
	elif target_grid_position.x < unit.grid_position.x:
		unit.animated_sprite_2d.scale = Vector2(-1, 1)
	

func is_obstacle(grid_position: Vector2i) -> bool:
	if GridManager.grid_service.is_grid_occupied(grid_position):
		return false
	return not GridManager.grid_service.is_grid_walkable(grid_position)


func is_occupied_by_ally(grid_position: Vector2i) -> bool:
	if not GridManager.grid_service.is_grid_occupied(grid_position):
		return false
	return GridManager.grid_service.get_grid_occupied(grid_position).is_enemy == unit.is_enemy
	

func hit_obstacle(starting_grid: Vector2i, ending_grid: Vector2i) -> bool:
	var start_world_position: Vector2 = GridManager.grid_service.get_world_position(starting_grid)
	var end_world_position: Vector2 = GridManager.grid_service.get_world_position(ending_grid)
	var query_parameters = PhysicsRayQueryParameters2D.create(start_world_position, end_world_position, 2)
	var raycast_result = get_tree().root.world_2d.direct_space_state.intersect_ray(query_parameters)
	return not raycast_result.is_empty()

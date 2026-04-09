extends RefCounted
class_name ActionExecution


var action: BaseAction
var actor: Unit
var target_grid_position: Vector2i
var target_world_position: Vector2
var affected_cells: Array[Vector2i] = []
var action_request: ActionRequest

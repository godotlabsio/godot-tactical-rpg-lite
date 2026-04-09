extends Node2D
class_name Sword


@onready var animation_player: AnimationPlayer = $AnimationPlayer

var execution: ActionExecution
var on_impact: Callable
var on_finished: Callable


func set_up(execution: ActionExecution, on_impact: Callable, on_finished: Callable) -> void:
	self.execution = execution
	self.on_impact = on_impact
	self.on_finished = on_finished
	var unit := execution.actor
	var target_grid_position := execution.target_grid_position
	
	if target_grid_position.y > unit.grid_position.y:
		rotation_degrees = 180
	elif target_grid_position.y < unit.grid_position.y:
		rotation_degrees = 0
	else:
		rotation_degrees = 90
	
	animation_player.play("attack")


func deal_damage() -> void:
	on_impact.call()


func animation_finished() -> void:
	on_finished.call()
	queue_free()

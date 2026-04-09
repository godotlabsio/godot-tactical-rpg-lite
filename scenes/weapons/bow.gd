extends Node2D
class_name Bow


@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var shoot_point: Node2D = $ShootPoint

@export var arrow_scene: PackedScene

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
		rotation_degrees = 90
	elif target_grid_position.y < unit.grid_position.y:
		rotation_degrees = -90
	
	animation_player.play("shoot")
	

func shoot() -> void:
	var arrow: Projectile = arrow_scene.instantiate()
	get_tree().current_scene.add_child(arrow)
	arrow.global_position = shoot_point.global_position
	arrow.set_up(execution, on_impact, on_finished)
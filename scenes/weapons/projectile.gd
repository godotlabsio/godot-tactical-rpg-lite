extends Node2D
class_name Projectile

@export var impact_effect_scene: PackedScene
@export var speed: int = 500

var execution: ActionExecution
var on_impact: Callable
var on_finished: Callable
var target_world_position: Vector2


func set_up(execution: ActionExecution, on_impact: Callable, on_finished: Callable) -> void:
	self.execution = execution
	self.on_impact = on_impact
	self.on_finished = on_finished
	target_world_position = execution.target_world_position
	look_at(target_world_position)


func _process(delta: float) -> void:
	global_position = global_position.move_toward(target_world_position, speed * delta)
	if global_position == target_world_position:
		if impact_effect_scene != null:
			var impact_effect: Node2D = impact_effect_scene.instantiate()
			get_tree().current_scene.add_child(impact_effect)
			impact_effect.global_position = global_position
		on_impact.call()
		on_finished.call()
		queue_free()
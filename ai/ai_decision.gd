extends RefCounted
class_name AiDecision


var actor: Unit
var chosen_action: BaseAction
var target_cell: Vector2i
var target_units: Array[Unit] = []
var score: int = 0

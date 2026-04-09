extends Resource
class_name BattleObjective


@export var objective_name: String = "Objective"


func is_completed(battle_session: BattleSession) -> bool:
	return false

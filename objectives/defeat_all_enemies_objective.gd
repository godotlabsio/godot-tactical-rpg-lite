extends BattleObjective
class_name DefeatAllEnemiesObjective


func _init() -> void:
	objective_name = "Defeat All Enemies"


func is_completed(battle_session: BattleSession) -> bool:
	return battle_session.enemy_units.is_empty()

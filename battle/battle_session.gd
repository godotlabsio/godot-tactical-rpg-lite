extends RefCounted
class_name BattleSession


signal battle_won()
signal battle_lost()
signal player_selection_requested(unit: Unit)

var player_units: Array[Unit] = []
var enemy_units: Array[Unit] = []
var victory_objectives: Array[BattleObjective] = []

var battle_active: bool = false
var battle_result: StringName = &""

func start(objectives: Array[BattleObjective] = []) -> void:
	battle_active = true
	battle_result = &""
	victory_objectives = objectives.duplicate()


func register_unit(unit: Unit) -> void:
	if unit.is_enemy:
		if enemy_units.has(unit):
			return
		enemy_units.append(unit)
	else:
		if player_units.has(unit):
			return
		player_units.append(unit)


func unregister_unit(unit: Unit) -> void:
	if unit.is_enemy:
		enemy_units.erase(unit)
	else:
		player_units.erase(unit)


func on_unit_died(unit: Unit) -> void:
	if not battle_active:
		return
	
	# Keep the selection on a living player unit after one dies.
	if not unit.is_enemy and PlayerActionManager.selected_unit == unit and not player_units.is_empty():
		player_selection_requested.emit(player_units[0])
	
	evaluate_battle_state()


func evaluate_battle_state() -> void:
	if not battle_active:
		return
	
	if are_victory_objectives_completed():
		finish(&"victory")
		battle_won.emit()
		return
	
	if is_defeat():
		finish(&"defeat")
		battle_lost.emit()


func are_victory_objectives_completed() -> bool:
	if victory_objectives.is_empty():
		return enemy_units.is_empty()
	
	for objective: BattleObjective in victory_objectives:
		if objective == null:
			continue
		if not objective.is_completed(self):
			return false
	return true


func is_victory() -> bool:
	return are_victory_objectives_completed()


func is_defeat() -> bool:
	return player_units.is_empty()


func finish(outcome: StringName) -> void:
	battle_active = false
	battle_result = outcome


func clear() -> void:
	player_units.clear()
	enemy_units.clear()
	victory_objectives.clear()
	battle_active = false
	battle_result = &""

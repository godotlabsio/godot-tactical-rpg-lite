extends Node


var is_performing_action: bool = false


func try_perform_ai_action() -> void:
	if is_performing_action:
		return
	
	if not try_perform_action():
		BattleFlow.complete_enemy_turn()


func try_perform_action() -> bool:
	if GameManager.battle_session == null:
		return false
	# Run one enemy action at a time so the turn stays easy to follow.
	for enemy: Unit in GameManager.battle_session.enemy_units:
		if try_perform_enemy_action(enemy):
			return true
	return false


func try_perform_enemy_action(enemy: Unit) -> bool:
	var enemy_ai := enemy.get_node_or_null("EnemyAI")
	if enemy_ai == null:
		return false
	
	var decision: AiDecision = enemy_ai.think()
	if decision == null:
		return false
	
	return execute_decision(decision)


func execute_decision(decision: AiDecision) -> bool:
	if decision.chosen_action == null:
		return false
	
	is_performing_action = true
	decision.chosen_action.start_action(decision.target_cell, on_action_finished)
	return true


func on_action_finished() -> void:
	is_performing_action = false
	if GameManager.battle_session != null:
		GameManager.battle_session.evaluate_battle_state()

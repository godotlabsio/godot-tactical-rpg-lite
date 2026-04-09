extends Node


signal battle_started(session)
signal player_turn_started()
signal enemy_turn_started()
signal battle_finished(outcome)

enum BattlePhase {
	NONE,
	PLAYER_TURN,
	ENEMY_TURN,
	FINISHED,
}

var battle_session: BattleSession
var phase: int = BattlePhase.NONE
var battle_active: bool = false


func _ready() -> void:
	GameManager.game_win.connect(on_game_win)
	GameManager.game_over.connect(on_game_over)

func start_battle(session: BattleSession) -> void:
	battle_session = session
	battle_active = session != null and session.battle_active
	phase = BattlePhase.NONE
	if not battle_active:
		return

	battle_started.emit(session)
	start_player_turn()


func start_player_turn() -> void:
	if not battle_active:
		return

	phase = BattlePhase.PLAYER_TURN
	player_turn_started.emit()


func request_enemy_turn() -> void:
	if not battle_active:
		return
	if phase == BattlePhase.ENEMY_TURN:
		return

	phase = BattlePhase.ENEMY_TURN
	enemy_turn_started.emit()


func complete_enemy_turn() -> void:
	if not battle_active:
		return

	start_player_turn()


func finish_battle(outcome: StringName) -> void:
	if phase == BattlePhase.FINISHED:
		return

	battle_active = false
	phase = BattlePhase.FINISHED
	battle_finished.emit(outcome)


func clear() -> void:
	battle_session = null
	battle_active = false
	phase = BattlePhase.NONE


func on_game_win() -> void:
	finish_battle(&"victory")


func on_game_over() -> void:
	finish_battle(&"defeat")

extends Node

const DEFAULT_PLAYER_UNIT_SCENES: Array[PackedScene] = [
	preload("res://scenes/units/player_units/knight_unit.tscn"),
	preload("res://scenes/units/player_units/archer_unit.tscn"),
]
const DEFAULT_OBJECTIVE_SCRIPT := preload("res://objectives/defeat_all_enemies_objective.gd")

signal game_over()
signal game_win()

var battle_session: BattleSession


func _ready() -> void:
	enter_battle()


func create_battle_session() -> BattleSession:
	if battle_session != null:
		battle_session.clear()
	battle_session = BattleSession.new()
	var objectives: Array[BattleObjective] = [DEFAULT_OBJECTIVE_SCRIPT.new()]
	battle_session.start(objectives)
	battle_session.battle_won.connect(on_battle_won)
	battle_session.battle_lost.connect(on_battle_lost)
	battle_session.player_selection_requested.connect(on_player_selection_requested)
	return battle_session


func enter_battle() -> void:
	create_battle_session()


func spawn_player_units() -> void:
	if battle_session == null or get_tree().current_scene == null:
		return
	var spawn_position_index: int = 0
	var spawn_positions: Array[Node2D] = get_tree().current_scene.player_spawn_positions
	for unit_scene: PackedScene in DEFAULT_PLAYER_UNIT_SCENES:
		if spawn_position_index < spawn_positions.size():
			if unit_scene == null:
				continue
			var unit: Unit = unit_scene.instantiate()
			get_tree().current_scene.add_child(unit)
			unit.global_position = spawn_positions[spawn_position_index].global_position
			spawn_position_index += 1


func on_player_selection_requested(unit: Unit) -> void:
	PlayerActionManager.set_selected_unit(unit)


func on_battle_won() -> void:
	game_win.emit()


func on_battle_lost() -> void:
	game_over.emit()


func exit_game() -> void:
	if battle_session != null:
		battle_session.clear()
	battle_session = null
	BattleFlow.clear()
	GridManager.nav_layer = null
	GridManager.visual_layer = null
	PlayerActionManager.is_performing_action = false
	PlayerActionManager.clear_selection()
	EnemyActionManager.is_performing_action = false


func restart_battle() -> void:
	exit_game()
	enter_battle()

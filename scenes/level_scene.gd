extends Node

@onready var visual_layer: TileMapLayer = $Map/VisualLayer
@onready var state_machine: StateMachine = $StateMachine

@export var player_spawn_positions: Array[Node2D]

func _ready() -> void:
	GridManager.visual_layer = visual_layer
	
	var session: BattleSession = GameManager.battle_session
	if session == null:
		return
	
	GameManager.spawn_player_units()
	# Lock spawned units into the grid before the first turn starts.
	for unit: Unit in session.player_units:
		GridManager.grid_service.set_grid_walkable(unit.grid_position, false)
		GridManager.grid_service.set_grid_occupied(unit.grid_position, unit)
	for unit: Unit in session.enemy_units:
		GridManager.grid_service.set_grid_walkable(unit.grid_position, false)
		GridManager.grid_service.set_grid_occupied(unit.grid_position, unit)
	
	if not session.player_units.is_empty():
		var unit: Unit = session.player_units[0]
		PlayerActionManager.set_selected_unit(unit)
	
	state_machine.launch_state_machine()
	BattleFlow.start_battle(session)

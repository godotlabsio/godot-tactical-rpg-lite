extends Node2D
class_name Unit


signal unit_died(unit: Unit)
signal action_point_changed(action_point: int)

@onready var unit_hit_sound_player: AudioStreamPlayer = $Sounds/UnitHitSoundPlayer
@onready var unit_dead_sound_player: AudioStreamPlayer = $Sounds/UnitDeadSoundPlayer

@onready var actions_manager: ActionsManager = $ActionsManager
@onready var unit_area: Area2D = $UnitArea
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var weapon_slot: Node2D = $AnimatedSprite2D/WeaponSlot
@onready var health: Health = $Health

@export var unit_stats: UnitStats
@export var is_enemy: bool = false
@export var action_points: int = 2

var grid_position: Vector2i:
	get: return GridManager.grid_service.get_grid_position(global_position)

var current_action_points: int:
	set (value):
		current_action_points = value
		action_point_changed.emit(value)

var is_dead : bool = false


func _ready() -> void:
	BattleFlow.player_turn_started.connect(on_player_turn_started)
	BattleFlow.enemy_turn_started.connect(on_enemy_turn_started)
	unit_area.unit_selected.connect(on_unit_selected)
	health.health_changed.connect(on_health_changed)
	
	apply_unit_stats()
	current_action_points = action_points
	if GameManager.battle_session != null:
		GameManager.battle_session.register_unit(self)
		unit_died.connect(GameManager.battle_session.on_unit_died)


func apply_unit_stats() -> void:
	if unit_stats == null:
		return
	is_enemy = unit_stats.is_enemy
	action_points = unit_stats.action_points
	health.configure(unit_stats.max_health)


func get_attack_power(default_value: int = 5) -> int:
	if unit_stats == null:
		return default_value
	return unit_stats.attack_power


func on_health_changed(health_point: int) -> void:
	if health_point <= 0:
		die()
		


func on_unit_selected() -> void:
	PlayerActionManager.set_selected_unit(self)


func on_player_turn_started() -> void:
	if is_enemy:
		return
	current_action_points = action_points


func on_enemy_turn_started() -> void:
	if is_enemy:
		current_action_points = action_points


func take_damage(damage_amount: int) -> void:
	unit_hit_sound_player.play()
	health.take_damage(damage_amount)


func die() -> void:
	is_dead = true
	unit_dead_sound_player.play()
	GridManager.grid_service.set_grid_occupied(grid_position, null)
	GridManager.grid_service.set_grid_walkable(grid_position, true)
	if GameManager.battle_session != null:
		GameManager.battle_session.unregister_unit(self)
	unit_died.emit(self)
	animated_sprite_2d.play("die")
	await animated_sprite_2d.animation_finished
	queue_free()
	
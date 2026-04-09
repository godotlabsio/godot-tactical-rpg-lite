extends MarginContainer

@onready var end_turn_button: Button = $EndTurnButton
@onready var turn_label: Label = $TurnLabel


func _ready() -> void:
	AudioManager.register_button(end_turn_button)
	end_turn_button.pressed.connect(on_end_turn_button_pressed)
	BattleFlow.player_turn_started.connect(on_player_turn_started)
	BattleFlow.enemy_turn_started.connect(on_enemy_turn_started)


func on_end_turn_button_pressed() -> void:
	if PlayerActionManager.is_performing_action or EnemyActionManager.is_performing_action:
		return
	BattleFlow.request_enemy_turn()


func on_player_turn_started() -> void:
	turn_label.text = "Player Turn"


func on_enemy_turn_started() -> void:
	turn_label.text = "Enemy Turn"
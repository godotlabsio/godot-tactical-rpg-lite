extends Button
class_name ActionCardUI


var action: BaseAction
@onready var texture_rect: TextureRect = $TextureRect


func _ready() -> void:
	AudioManager.register_button(self)
	pressed.connect(on_action_selected)


func set_up(action: BaseAction) -> void:
	self.action = action
	texture_rect.texture = action.action_icon


func on_action_selected() -> void:
	PlayerActionManager.set_selected_action(action)

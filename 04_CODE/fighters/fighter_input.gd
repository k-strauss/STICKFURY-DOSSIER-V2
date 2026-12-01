extends Node
class_name FighterInput
@export var player_prefix := "p1_"
func axis() -> float:
	return Input.get_axis(player_prefix + "left", player_prefix + "right")
func pressed(action: String) -> bool:
	return Input.is_action_just_pressed(player_prefix + action)
func held(action: String) -> bool:
	return Input.is_action_pressed(player_prefix + action)

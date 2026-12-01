extends Node
class_name GuardController
@export var reduction := 0.65
var guarding := false
func set_guard(value: bool) -> void: guarding = value
func mitigated_damage(amount: int) -> int:
	return roundi(amount * (1.0-reduction)) if guarding else amount

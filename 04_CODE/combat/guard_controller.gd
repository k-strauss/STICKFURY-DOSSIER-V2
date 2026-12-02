extends Node
class_name GuardController

@export_range(0.0, 1.0) var reduction := 0.65
var guarding := false

func set_guard(value: bool) -> void:
	guarding = value

func mitigated_damage(amount: int) -> int:
	if amount <= 0:
		return 0
	return maxi(1, roundi(amount * (1.0 - reduction))) if guarding else amount

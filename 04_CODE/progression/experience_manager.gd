extends Node
class_name ExperienceManager

signal experience_changed(current_xp: int, current_level: int)
var xp := 0
var level := 1

func add_xp(amount: int) -> void:
	if amount <= 0:
		return
	xp += amount
	while xp >= xp_required_for_next_level():
		xp -= xp_required_for_next_level()
		level += 1
	experience_changed.emit(xp, level)

func xp_required_for_next_level() -> int:
	return level * 100

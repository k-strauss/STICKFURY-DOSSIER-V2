extends Control
class_name CharacterSelect

@export var fighter_ids: Array[String] = ["Blaze", "Phantom", "Vortex", "Void", "Volt", "Shadow", "Titan", "Frost", "Nova", "Pulse", "Reaper", "Axiom"]
var selected_index := 0
signal fighter_confirmed(id: String)

func select_index(index: int) -> void:
	if fighter_ids.is_empty():
		selected_index = -1
		return
	selected_index = clampi(index, 0, fighter_ids.size() - 1)

func confirm() -> void:
	if selected_index >= 0 and selected_index < fighter_ids.size():
		fighter_confirmed.emit(fighter_ids[selected_index])

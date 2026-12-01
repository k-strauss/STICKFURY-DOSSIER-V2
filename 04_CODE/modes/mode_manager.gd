extends Node
class_name ModeManager
enum Mode { QUICK, TRAINING, LOCAL, TOURNAMENT, SURVIVAL, BOSS }
var selected_mode: Mode=Mode.QUICK
signal mode_selected(mode: Mode)
func select_mode(value: Mode) -> void:
 selected_mode=value; mode_selected.emit(value)
func get_mode_name() -> String:
 return ["Combat rapide","Entraînement","Duel local","Tournoi","Survie","Boss"][selected_mode]

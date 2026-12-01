extends Node

signal match_started
signal match_finished(winner_id)

var current_mode: String = "quick"
var round_number: int = 1

func start_match(mode: String = "quick") -> void:
    current_mode = mode
    round_number = 1
    match_started.emit()

func finish_match(winner_id: int) -> void:
    match_finished.emit(winner_id)

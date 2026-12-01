extends Node
class_name RoundManager
signal round_ended(winner: Node)
@export var rounds_to_win := 2
var wins := {}
func record_win(fighter: Node) -> void:
	wins[fighter] = wins.get(fighter,0)+1
	if wins[fighter] >= rounds_to_win: round_ended.emit(fighter)

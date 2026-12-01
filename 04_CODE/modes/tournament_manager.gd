extends Node
class_name TournamentManager
var entrants: Array[Node] = []
var winners: Array[Node] = []
func start(players: Array[Node]) -> void:
	entrants=players.duplicate()
	winners.clear()
func submit_winner(fighter: Node) -> void:
	winners.append(fighter)
func next_round() -> Array[Node]:
	entrants=winners.duplicate()
	winners.clear()
	return entrants

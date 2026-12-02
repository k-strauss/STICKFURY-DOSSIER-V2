extends Node
class_name TournamentManager

signal tournament_finished(winner: Node)
var entrants: Array[Node] = []
var winners: Array[Node] = []

func start(players: Array[Node]) -> void:
	entrants = players.duplicate()
	winners.clear()

func submit_winner(fighter: Node) -> void:
	if fighter == null or winners.has(fighter):
		return
	winners.append(fighter)

func next_round() -> Array[Node]:
	if entrants.size() <= 1:
		if entrants.size() == 1:
			tournament_finished.emit(entrants[0])
		return entrants
	entrants = winners.duplicate()
	winners.clear()
	return entrants

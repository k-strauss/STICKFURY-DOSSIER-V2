extends Node
class_name SurvivalManager
var wave := 0
var defeated := 0
func next_wave() -> int:
	wave+=1
	defeated=0
	return wave
func enemy_defeated() -> void: defeated+=1

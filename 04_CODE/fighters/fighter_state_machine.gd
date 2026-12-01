extends Node
class_name FighterStateMachine
enum State { IDLE, RUN, JUMP, FALL, ATTACK, BLOCK, DASH, HIT, KO }
var current_state: State = State.IDLE
func change_state(next_state: State) -> void:
	if current_state == State.KO: return
	current_state = next_state
func force_ko() -> void:
	current_state = State.KO

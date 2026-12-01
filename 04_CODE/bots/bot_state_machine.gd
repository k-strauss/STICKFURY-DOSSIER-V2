extends Node
class_name BotStateMachine
enum State { APPROACH, ATTACK, RETREAT, DEFEND }
var state: State=State.APPROACH
func choose_state(distance: float, own_health_ratio: float) -> State:
 if own_health_ratio<0.2: state=State.DEFEND
 elif distance>150: state=State.APPROACH
 else: state=State.ATTACK
 return state

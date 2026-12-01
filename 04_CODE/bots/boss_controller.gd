extends Node
class_name BossController
signal phase_changed(phase: int)
@export var phases := 3
var phase := 1
func update_phase(health_ratio: float) -> void:
	var target=clampi(int(ceil(health_ratio*phases)),1,phases)
	if target != phase:
		phase=target
		phase_changed.emit(phase)

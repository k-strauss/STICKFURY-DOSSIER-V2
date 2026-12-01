extends Node
class_name ModeManager
enum Mode { QUICK, TRAINING, LOCAL, TOURNAMENT, SURVIVAL, BOSS }
var mode: Mode = Mode.QUICK
func set_mode(value: Mode) -> void: mode=value

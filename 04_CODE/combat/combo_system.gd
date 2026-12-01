extends Node

var combo_count: int = 0
var reset_delay: float = 1.0
var timer: Timer

func _ready() -> void:
    timer = Timer.new()
    timer.one_shot = true
    timer.wait_time = reset_delay
    timer.timeout.connect(reset_combo)
    add_child(timer)

func register_hit() -> int:
    combo_count += 1
    timer.start()
    return combo_count

func reset_combo() -> void:
    combo_count = 0

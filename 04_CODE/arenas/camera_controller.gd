extends Camera2D

@export var follow_target: Node2D
@export var smooth_speed: float = 5.0

func _process(delta: float) -> void:
    if is_instance_valid(follow_target):
        global_position = global_position.lerp(follow_target.global_position, clampf(delta * smooth_speed, 0.0, 1.0))

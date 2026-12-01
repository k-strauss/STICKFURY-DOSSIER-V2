extends Node

@export var cooldown_seconds: float = 3.0
var available: bool = true

func activate() -> bool:
    if not available:
        return false
    available = false
    _reset_after_cooldown()
    return true

func _reset_after_cooldown() -> void:
    await get_tree().create_timer(cooldown_seconds).timeout
    available = true

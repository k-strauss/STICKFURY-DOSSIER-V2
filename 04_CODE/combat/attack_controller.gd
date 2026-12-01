extends Node

@export var attack_damage: int = 12
@export var attack_cooldown: float = 0.35
var ready_to_attack: bool = true

func attempt_attack(target: Node) -> void:
    if not ready_to_attack:
        return
    ready_to_attack = false
    if target and target.has_method("apply_damage"):
        target.apply_damage(attack_damage)
    await get_tree().create_timer(attack_cooldown).timeout
    ready_to_attack = true

# Prototype only: replace direct target passing with timed Area2D hitboxes,
# animation events and collision filtering in the combat integration step.

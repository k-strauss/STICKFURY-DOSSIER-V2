extends Node

func deal_damage(target: Node, amount: int) -> void:
    if target and target.has_method("apply_damage"):
        target.apply_damage(amount)

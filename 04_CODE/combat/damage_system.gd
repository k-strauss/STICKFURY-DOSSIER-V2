extends Node
class_name DamageSystem
static func apply_damage(target: Node, amount: int, knockback: float, source_position: Vector2) -> bool:
 if not target or not target.has_method("receive_hit"): return false
 target.receive_hit(amount,knockback,source_position)
 return true

extends Area2D
class_name Hurtbox
@export var owner_fighter: Node
func receive_hit(damage: int, knockback: float, source_position: Vector2) -> void:
	if owner_fighter and owner_fighter.has_method("receive_hit"):
		owner_fighter.receive_hit(damage, knockback, source_position)

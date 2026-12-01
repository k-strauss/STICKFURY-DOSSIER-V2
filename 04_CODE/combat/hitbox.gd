extends Area2D
class_name Hitbox
@export var damage := 10
@export var knockback := 220.0
@export var active := false
func _ready() -> void:
	monitoring = active
func set_active(value: bool) -> void:
	active = value
	monitoring = value
func _on_body_entered(body: Node2D) -> void:
	if not active or not body.has_method("receive_hit"): return
	body.receive_hit(damage, knockback, global_position)

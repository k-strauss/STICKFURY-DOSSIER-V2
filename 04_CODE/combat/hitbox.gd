extends Area2D
class_name Hitbox

@export var damage := 10
@export var knockback := 220.0
@export var owner_fighter: Node2D

var active := false
var _hit_targets: Dictionary = {}

func _ready() -> void:
	monitoring = false
	body_entered.connect(_on_body_entered)

func set_active(value: bool) -> void:
	if value and not active:
		_hit_targets.clear()
	active = value
	monitoring = value

func _on_body_entered(body: Node2D) -> void:
	if not active or body == owner_fighter or not is_instance_valid(body):
		return
	if body.has_method("receive_hit"):
		var target_id := body.get_instance_id()
		if _hit_targets.has(target_id):
			return
		_hit_targets[target_id] = true
		body.receive_hit(damage, knockback, global_position)

extends Node
class_name AttackController

signal attack_started
signal attack_finished

@export var cooldown := 0.35
@export var active_time := 0.12
@export var attack_damage := 12
@export var hitbox: Hitbox

var ready_attack := true
var _attacking := false

func attack() -> void:
	if not ready_attack or _attacking:
		return
	if hitbox == null:
		push_warning("AttackController: aucune Hitbox assignée.")
		return
	_attacking = true
	ready_attack = false
	attack_started.emit()
	hitbox.damage = attack_damage
	hitbox.set_active(true)
	await get_tree().create_timer(maxf(0.01, active_time)).timeout
	if is_instance_valid(hitbox):
		hitbox.set_active(false)
	attack_finished.emit()
	await get_tree().create_timer(maxf(0.0, cooldown - active_time)).timeout
	_attacking = false
	ready_attack = true

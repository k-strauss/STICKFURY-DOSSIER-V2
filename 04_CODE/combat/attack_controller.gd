extends Node
class_name AttackController
signal attack_started
@export var cooldown:=0.35
@export var attack_damage:=12
@export var hitbox: Hitbox
var ready_attack:=true
func attack() -> void:
 if not ready_attack: return
 ready_attack=false; attack_started.emit()
 if hitbox: hitbox.damage=attack_damage; hitbox.set_active(true)
 await get_tree().create_timer(0.12).timeout
 if hitbox: hitbox.set_active(false)
 await get_tree().create_timer(maxf(0.0,cooldown-0.12)).timeout
 ready_attack=true

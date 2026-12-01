extends Node
class_name BotController
@export var fighter: FighterBase
@export var target: FighterBase
@export var attack_controller: AttackController
@export var attack_distance:=100.0
@export var decision_delay:=0.3
var timer:=0.0
func _physics_process(delta: float) -> void:
 if not fighter or not target or target.is_ko or fighter.is_ko: return
 timer-=delta
 if timer>0: return
 timer=decision_delay
 var dx=target.global_position.x-fighter.global_position.x
 if absf(dx)>attack_distance:
  fighter.velocity.x=sign(dx)*fighter.move_speed*0.65
 else:
  fighter.velocity.x=0
  if attack_controller: attack_controller.attack()

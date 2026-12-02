extends Node
class_name BotController

@export var fighter: FighterBase
@export var target: FighterBase
@export var attack_controller: AttackController
@export var attack_distance := 100.0
@export var decision_delay := 0.3
@export var retreat_health_ratio := 0.2

var timer := 0.0

func _ready() -> void:
	if fighter:
		fighter.player_controlled = false

func _physics_process(delta: float) -> void:
	if not is_instance_valid(fighter) or not is_instance_valid(target):
		return
	if fighter.is_ko or target.is_ko:
		fighter.set_external_move_direction(0.0)
		return

	timer -= delta
	if timer > 0.0:
		return
	timer = maxf(0.05, decision_delay)

	var dx := target.global_position.x - fighter.global_position.x
	var distance := absf(dx)
	if distance > attack_distance:
		fighter.set_external_move_direction(signf(dx) * 0.65)
	else:
		fighter.set_external_move_direction(0.0)
		if attack_controller:
			attack_controller.attack()

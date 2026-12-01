extends Node

@export var target: Node2D
@export var fighter: CharacterBody2D
@export var approach_distance: float = 80.0

func _physics_process(_delta: float) -> void:
    if not is_instance_valid(target) or not is_instance_valid(fighter):
        return
    var dist: float = fighter.global_position.distance_to(target.global_position)
    if dist > approach_distance:
        fighter.velocity.x = sign(target.global_position.x - fighter.global_position.x) * 150.0
    else:
        fighter.velocity.x = 0.0

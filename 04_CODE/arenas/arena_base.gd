extends Node2D
class_name ArenaBase
@export var arena_title: String="Arène"
@export var bounds: Rect2=Rect2(-1000,-600,2000,1200)
func clamp_fighter_position(fighter: Node2D) -> void:
 if fighter: fighter.global_position.x=clampf(fighter.global_position.x,bounds.position.x,bounds.position.x+bounds.size.x)

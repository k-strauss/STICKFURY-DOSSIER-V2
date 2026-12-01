extends Node
class_name AbilityController
signal ability_ready
@export var cooldown:=5.0
var remaining:=0.0
func _process(delta: float) -> void:
 if remaining>0:
  remaining=maxf(0,remaining-delta)
  if remaining==0: ability_ready.emit()
func activate() -> bool:
 if remaining>0: return false
 remaining=cooldown
 return true

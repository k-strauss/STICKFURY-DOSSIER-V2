extends Node
class_name ComboSystem
signal combo_updated(count: int)
@export var reset_seconds:=1.4
var count:=0
var remaining:=0.0
func _process(delta: float) -> void:
 if count>0:
  remaining-=delta
  if remaining<=0: reset()
func register_hit() -> int:
 count+=1; remaining=reset_seconds; combo_updated.emit(count); return count
func reset() -> void:
 count=0; remaining=0; combo_updated.emit(0)

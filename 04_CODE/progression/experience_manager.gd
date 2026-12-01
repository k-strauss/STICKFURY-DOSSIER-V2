extends Node
class_name ExperienceManager
var xp := 0
var level := 1
func add_xp(amount: int) -> void:
	xp=maxi(0,xp+amount)
	while xp >= level*100:
		xp-=level*100
		level+=1

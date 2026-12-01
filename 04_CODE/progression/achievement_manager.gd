extends Node
class_name AchievementManager
var unlocked: Dictionary={}
func unlock(id: String) -> bool:
	if unlocked.has(id): return false
	unlocked[id]=true
	return true
func is_unlocked(id: String) -> bool: return unlocked.get(id,false)

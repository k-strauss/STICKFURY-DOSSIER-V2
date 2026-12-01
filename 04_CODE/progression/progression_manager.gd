extends Node
class_name ProgressionManager
var total_xp:=0
var unlocked_fighters: Array[String]=["Blaze"]
var unlocked_skins: Array[String]=[]
signal xp_changed(total: int)
func award_xp(amount: int) -> void:
 total_xp=maxi(0,total_xp+amount); xp_changed.emit(total_xp)
func unlock_fighter(id: String) -> bool:
 if id in unlocked_fighters: return false
 unlocked_fighters.append(id); return true
func owns_fighter(id: String) -> bool: return id in unlocked_fighters

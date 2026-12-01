extends Control
class_name CharacterSelect
@export var fighter_ids: Array[String]=["Blaze","Phantom","Vortex","Void","Volt","Shadow","Titan","Frost","Nova","Pulse","Reaper","Axiom"]
var selected_index:=0
signal fighter_confirmed(id: String)
func select_index(index: int) -> void:
 selected_index=clampi(index,0,fighter_ids.size()-1)
func confirm() -> void:
 if fighter_ids.size()>0: fighter_confirmed.emit(fighter_ids[selected_index])

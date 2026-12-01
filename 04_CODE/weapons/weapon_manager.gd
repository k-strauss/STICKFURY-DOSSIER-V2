extends Node
class_name WeaponManager
var equipped_weapon: Resource
func equip(data: Resource) -> void: equipped_weapon=data
func bonus_damage() -> int:
	return int(equipped_weapon.damage_bonus) if equipped_weapon and "damage_bonus" in equipped_weapon else 0

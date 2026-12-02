extends Node
class_name WeaponManager

var equipped_weapon: WeaponData

func equip(data: WeaponData) -> void:
	equipped_weapon = data

func bonus_damage() -> int:
	return equipped_weapon.damage_bonus if equipped_weapon != null else 0

func attack_reach(default_reach: float) -> float:
	return equipped_weapon.reach if equipped_weapon != null else default_reach

func attack_cooldown(default_cooldown: float) -> float:
	return equipped_weapon.cooldown if equipped_weapon != null else default_cooldown

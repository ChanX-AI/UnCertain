extends Node2D

func _ready() -> void:
	Globals.weapon_dropped.connect(_on_weapon_dropped)
	Globals.current_weapon = Globals.weapons_list["Fist"].instantiate()
	
func _on_weapon_dropped(weapon: Weapon, ammo: int):
	weapon.global_position = Globals.player.global_position
	add_child(weapon)
	weapon.current_ammo = ammo

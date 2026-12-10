extends Node2D

func _ready() -> void:
	Globals.weapon_dropped.connect(_on_weapon_dropped)
	
func _on_weapon_dropped(weapon: Weapon):
	weapon.global_position = Globals.player.global_position
	add_child(weapon)

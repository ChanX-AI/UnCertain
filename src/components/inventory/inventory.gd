class_name Inventory
extends Node

var weapon_container: Array[Weapon] = []
const MAX_WEAPONS_SIZE := 3
var weapon_pointer: int = 0

func _ready() -> void:
	weapon_container = [Globals.weapons_list["Fist"]]
	Globals.add_to_inventory.connect(add_item)
	Globals.weapon_switch_pressed.connect(switch_weapon)

func add_item(item: Node2D) -> void:
	if item is Weapon:
		if weapon_container.size() != MAX_WEAPONS_SIZE:
			weapon_container.append(Globals.weapons_list[item.weapon_data.name])
		else:
			if weapon_pointer == 0:
				weapon_container[-1] = Globals.weapons_list[item.weapon_data.name]
			else:
				var new_weapon = Globals.weapons_list[weapon_container[weapon_pointer].weapon_data.name]
				new_weapon.global_position =  Globals.player.global_position
				Globals.WORLD_SCENE.add_child(new_weapon)
				weapon_container[weapon_pointer] = Globals.weapons_list[item.weapon_data.name]
				Globals.current_weapon = weapon_container[weapon_pointer]
				Globals.emit_current_weapon_indicator_changed()
		item.queue_free()
				
func switch_weapon() -> void:
	weapon_pointer = (weapon_pointer + 1) % weapon_container.size()
	Globals.current_weapon = weapon_container[weapon_pointer]
		
	
	
	
	
	
	

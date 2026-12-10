class_name Inventory
extends Node

var weapon_container: Array[Weapon] = []
const MAX_WEAPONS_SIZE := 3
var weapon_pointer: int = 0

func _ready() -> void:
	weapon_container = [Globals.weapons_list["Fist"].instantiate()]
	Globals.add_to_inventory.connect(add_item)
	Globals.weapon_switch_pressed.connect(switch_weapon)

func add_item(item: Node2D) -> void:
	if item is Weapon:
		if weapon_container.size() != MAX_WEAPONS_SIZE:
			weapon_container.append(Globals.weapons_list[item.weapon_data.name].instantiate())
		else:
			var dropped_weapon = weapon_container[weapon_pointer]
			if weapon_pointer == 0:
				dropped_weapon = weapon_container[-1]
				weapon_container[-1] = Globals.weapons_list[item.weapon_data.name].instantiate()
			else:
				weapon_container[weapon_pointer] = Globals.weapons_list[item.weapon_data.name].instantiate()
				Globals.current_weapon = weapon_container[weapon_pointer]
				Globals.emit_current_weapon_indicator_changed()
			Globals.emit_weapon_dropped(dropped_weapon)
		item.queue_free()
		
func switch_weapon() -> void:
	weapon_pointer = (weapon_pointer + 1) % weapon_container.size()
	Globals.current_weapon = weapon_container[weapon_pointer]
		
	
	
	
	
	
	

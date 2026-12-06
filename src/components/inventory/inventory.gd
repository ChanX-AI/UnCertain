class_name Inventory
extends Node

enum ItemType { WEAPON }

var FistScene = preload("uid://b7ljojhq6scxg").instantiate()

static var inventory: Dictionary[ItemType, Array] = {}
static var current_weapon_index: int = 0
const WEAPONS_MAX_SIZE := 3

func _ready() -> void:
	Globals.add_to_inventory.connect(add_item)
	Globals.weapon_switch_pressed.connect(switch_weapon)
	inventory[ItemType.WEAPON] = [FistScene]
	Globals.current_weapon = inventory[ItemType.WEAPON][0]

func add_item(item: Node2D):
	if item is Weapon:
		if inventory[ItemType.WEAPON].size() == WEAPONS_MAX_SIZE:
			if current_weapon_index == 0:
				remove_item(inventory[ItemType.WEAPON][-1])
			else:
				remove_item(inventory[ItemType.WEAPON][current_weapon_index])
				inventory[ItemType.WEAPON].append(item)
				Globals.current_weapon = inventory[ItemType.WEAPON][current_weapon_index]
				Globals.emit_current_weapon_dropped()
		if inventory[ItemType.WEAPON].size() != WEAPONS_MAX_SIZE: inventory[ItemType.WEAPON].append(item)
		item.disable()
		
func remove_item(item: Node2D):
	if item is Weapon:
		if inventory[ItemType.WEAPON].has(item):
			inventory[ItemType.WEAPON].erase(item)
			item.enable()
		
func switch_weapon() -> void:
	var weapons = inventory[ItemType.WEAPON]
	current_weapon_index = (current_weapon_index + 1) % weapons.size()
	Globals.current_weapon = weapons[current_weapon_index]
		
	
	
	
	
	
	

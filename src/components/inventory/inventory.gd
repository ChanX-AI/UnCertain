class_name Inventory
extends Node

static var inventory: Dictionary = {}
static var weapon_pointer: int = 0

const MAX_WEAPONS_SIZE := 3

func _ready() -> void:
	Globals.add_to_inventory.connect(add_item)
	Globals.weapon_switch_pressed.connect(switch_weapon)
	Globals.shoot_pressed.connect(_on_shoot_pressed)
	inventory = {
		"weapon": [
			{"item": Globals.weapons_list["Fist"].instantiate(), "available_ammo": 0}
		]
	}
	Globals.current_weapon = inventory["weapon"][0]["item"]
	Globals.reload_finshed.connect(_on_reload_finshed)

func add_item(item: Node2D) -> void:
	if item is Weapon:
		if inventory["weapon"].size() != MAX_WEAPONS_SIZE:
			inventory["weapon"].append(get_weapon_item(item))
		else:
			var dropped_weapon = inventory["weapon"][weapon_pointer]["item"]
			var dropped_current_ammo
			if weapon_pointer == 0:
				dropped_weapon = inventory["weapon"][-1]["item"]
				inventory["weapon"][-1] = get_weapon_item(item)
				dropped_current_ammo = inventory["weapon"][-1]["available_ammo"]
			else:
				dropped_current_ammo = inventory["weapon"][weapon_pointer]["available_ammo"]
				inventory["weapon"][weapon_pointer] = get_weapon_item(item)
				Globals.current_weapon = inventory["weapon"][weapon_pointer]["item"]
				Globals.emit_current_weapon_indicator_changed()
			Globals.emit_weapon_dropped(dropped_weapon, dropped_current_ammo)
			Globals.emit_ammo_changed(inventory["weapon"][weapon_pointer]["available_ammo"])
		item.queue_free()
		
func switch_weapon() -> void:
	weapon_pointer = (weapon_pointer + 1) % inventory["weapon"].size()
	Globals.current_weapon = inventory["weapon"][weapon_pointer]["item"]
	Globals.emit_ammo_changed(inventory["weapon"][weapon_pointer]["available_ammo"])
	
func get_weapon_item(item: Weapon) -> Dictionary:
	return {
		"item": Globals.weapons_list[item.weapon_data.name].instantiate(),
		"available_ammo": item.current_ammo
	}
	
func _on_shoot_pressed() -> void:
	inventory["weapon"][weapon_pointer]["available_ammo"] -= 1
	
	if inventory["weapon"][weapon_pointer]["available_ammo"] < 0:
		inventory["weapon"][weapon_pointer]["available_ammo"] = inventory["weapon"][weapon_pointer]["item"].weapon_data.max_ammo
	
	Globals.emit_ammo_changed(inventory["weapon"][weapon_pointer]["available_ammo"])
	
func _on_reload_finshed(ammo: int) -> void:
	inventory["weapon"][weapon_pointer]["available_ammo"] = ammo
		
	
	
	
	
	
	

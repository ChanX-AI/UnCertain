class_name Global
extends Node

signal show_weapon_icon(weapon: Weapon)
signal remove_weapon_icon(weapon: Weapon)
signal weapon_icon_pressed(btn: WeaponPickButton)
signal add_to_inventory(item: Node2D)
signal weapon_switch_pressed
signal current_weapon_dropped

@onready var player: Player

var current_weapon: Weapon


func emit_show_weapon_icon(weapon: Weapon) -> void:
	show_weapon_icon.emit(weapon)
	
func emit_remove_weapon_icon(weapon: Weapon) -> void:
	remove_weapon_icon.emit(weapon)
	
func emit_weapon_icon_pressed(btn: WeaponPickButton) -> void:
	weapon_icon_pressed.emit(btn)
	
func emit_add_to_inventory(item: Node2D) -> void:
	add_to_inventory.emit(item)
	
func emit_weapon_switch_pressed() -> void:
	weapon_switch_pressed.emit()
	
func emit_current_weapon_dropped() -> void:
	current_weapon_dropped.emit()
	
	

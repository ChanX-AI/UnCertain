class_name Global
extends Node

signal show_weapon_icon(weapon: Weapon)
signal remove_weapon_icon(weapon: Weapon)
signal weapon_icon_pressed(btn: WeaponPickButton)
signal add_to_inventory(item: Node2D)
signal weapon_switch_pressed
signal current_weapon_indicator_changed
signal weapon_dropped(weapon: Weapon, ammo: int)
signal shoot_pressed
signal ammo_changed(ammo: int)
signal reload_finshed(ammo: int)

const MAX_WORLD_DISTANCE: float = 2096.0
const WORLD_WIDTH: float = 2048.0
const WORLD_HEIGHT: float = 2048.0

@onready var player: Player

var weapons_list = {
	"Fist": preload("uid://b7ljojhq6scxg"),
	"Pistol": preload("uid://ccwev5ey8gqt0"),
	"SMG": preload("uid://c0crjjjwys1a8"),
	"AK": preload("uid://ceha2kvqx56rh"),
	"MP40": preload("uid://bwr32mnk4w2uu")
}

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
	
func emit_current_weapon_indicator_changed() -> void:
	current_weapon_indicator_changed.emit()
	
func emit_weapon_dropped(weapon: Weapon, available_ammo: int = 0):
	weapon_dropped.emit(weapon, available_ammo)
	
func emit_shoot_pressed() -> void:
	shoot_pressed.emit()
	
func emit_ammo_changed(ammo: int) -> void:
	ammo_changed.emit(ammo)
	
func emit_reload_finshed(ammo: int) -> void:
	reload_finshed.emit(ammo)
	

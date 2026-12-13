class_name GameHUD
extends Control

const WEAPON_PICK_BUTON = preload("uid://bfta4xejqppj1")

@onready var weapon_panel: PanelContainer = $WeaponPanel
@onready var h_box_container: HBoxContainer = $WeaponPanel/ScrollContainer/HBoxContainer
@onready var current_weapon_texture: TextureRect = $WeaponIndicator/PanelContainer/TextureRect
@onready var item_pickup_sound: AudioStreamPlayer2D = $ItemPickupSound
@onready var weapon_switch_sound: AudioStreamPlayer2D = $WeaponSwitchSound
@onready var available_ammo_label: Label = $WeaponIndicator/PanelContainer/MarginContainer/AvailableAmmoLabel

var weapon_buttons: Dictionary = {}

func _ready() -> void:
	weapon_panel.hide()
	Globals.show_weapon_icon.connect(show_weapon_icon)
	Globals.remove_weapon_icon.connect(remove_weapon_icon)
	Globals.weapon_icon_pressed.connect(weapon_icon_pressed)
	Globals.current_weapon_indicator_changed.connect(change_current_weapon_texture)
	Globals.ammo_changed.connect(_on_ammo_changed)
			
func show_weapon_icon(weapon: Weapon) -> void:
	var weapon_btn := WEAPON_PICK_BUTON.instantiate()
	weapon_btn.texture_normal = weapon.weapon_data.icon
	h_box_container.add_child(weapon_btn)
	weapon_buttons[weapon] = weapon_btn
	weapon_panel.show()
	
func remove_weapon_icon(weapon: Weapon) -> void:
	if weapon_buttons.has(weapon):
		weapon_buttons[weapon].queue_free()
		weapon_buttons.erase(weapon)
	
	if weapon_buttons.is_empty():
		weapon_panel.hide()
		
func weapon_icon_pressed(btn: WeaponPickButton) -> void:
	for weapon in weapon_buttons:
		if btn == weapon_buttons[weapon]:
			remove_weapon_icon(weapon)
			Globals.emit_add_to_inventory(weapon)
			item_pickup_sound.play()
	

func _on_texture_button_pressed() -> void: # weapon switch pressed
	Globals.emit_weapon_switch_pressed()
	if Globals.current_weapon:
		change_current_weapon_texture()
	weapon_switch_sound.play()
		
func change_current_weapon_texture() -> void:
	current_weapon_texture.texture = Globals.current_weapon.weapon_data.icon
	
func _on_ammo_changed(ammo: int) -> void:
	available_ammo_label.text = str(ammo)

func _on_close_pressed() -> void:
	GameManager.load_main_menu_screen()

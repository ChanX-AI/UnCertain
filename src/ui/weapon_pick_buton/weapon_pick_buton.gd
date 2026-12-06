class_name WeaponPickButton
extends TextureButton


func _on_pressed() -> void:
	Globals.emit_weapon_icon_pressed(self)

extends Node

var _current_equipped_weapon: Weapon
var _previous_equipped_weapon: Weapon

var _aim_x

@onready var weapon_container: Node2D = $"../WeaponContainer"

func _ready() -> void:
	_current_equipped_weapon = Globals.current_weapon
	_previous_equipped_weapon = Globals.current_weapon
	
	_aim_x = weapon_container.position.x

func  _process(_delta: float) -> void:
	_current_equipped_weapon = Globals.current_weapon
	rotate_weapon()
	if (_current_equipped_weapon == _previous_equipped_weapon or
		_current_equipped_weapon == null): return
		
	for child in weapon_container.get_children():
		child.queue_free()
		
		_previous_equipped_weapon = _current_equipped_weapon
		
	if _current_equipped_weapon.weapon_data.name == "Fist": return
	
	var equipped_weapon = Globals.weapons_list[_current_equipped_weapon.weapon_data.name].instantiate()
	weapon_container.add_child(equipped_weapon)
	equipped_weapon.z_index = 3
	equipped_weapon.set_deferred("monitoring", false)
	equipped_weapon.collision_shape_2d.set_deferred("disabled", true)
	
func rotate_weapon() -> void:
	var fire_dir = Input.get_vector("fire_left", "fire_right", "fire_up", "fire_down")
	var angle = fire_dir.angle()
	var angle_deg = rad_to_deg(angle)
	weapon_container.rotation = angle
	
	'''if 0 < angle_deg and angle_deg <= 90:
		return
	elif 90 < angle_deg and angle_deg <= 180:
		weapon_container.position.x = -_aim_x
		weapon_container.scale.y = -1'''
		
	if 90 <= angle_deg and angle_deg <= 180:
		weapon_container.scale.y = -1
	else:
		weapon_container.scale.y = 1
	
		
		

extends Node

var _current_equipped_weapon: Weapon
var _previous_equipped_weapon: Weapon

@onready var weapon_container: Node2D = $"../WeaponContainer"
@onready var inventory: Inventory = $"../Inventory"

func _ready() -> void:
	_current_equipped_weapon = Globals.current_weapon
	_previous_equipped_weapon = Globals.current_weapon

func  _physics_process(_delta: float) -> void:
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
	equipped_weapon.is_equipped = true
	
	equipped_weapon.current_ammo = inventory.inventory["weapon"][inventory.weapon_pointer]["available_ammo"]
	
func rotate_weapon() -> void:
	var fire_dir = Input.get_vector("fire_left", "fire_right", "fire_up", "fire_down")
	var angle = fire_dir.angle()
	var angle_deg = rad_to_deg(angle)
	weapon_container.rotation = angle
	
	if (0 < angle_deg and angle_deg <= 90) or (-90 < angle_deg and angle_deg <= 0):
		weapon_container.scale.y = 1
	elif (90 < angle_deg and angle_deg <= 180) or (-180 < angle_deg and angle_deg <= -90):
		weapon_container.scale.y = -1
		
	
	
		
		

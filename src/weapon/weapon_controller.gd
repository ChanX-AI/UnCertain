extends Node

var _current_equipped_weapon: Weapon
var _previous_equipped_weapon: Weapon

@onready var aim_pivot: Node2D = $"../AimPivot"

func _ready() -> void:
	_current_equipped_weapon = Globals.current_weapon
	_previous_equipped_weapon = Globals.current_weapon

func  _process(_delta: float) -> void:
	_current_equipped_weapon = Globals.current_weapon
	
	if (_current_equipped_weapon == _previous_equipped_weapon or
		_current_equipped_weapon == null): return
		
	for child in aim_pivot.get_children():
		child.queue_free()
		
	_previous_equipped_weapon = _current_equipped_weapon
		
	if _current_equipped_weapon.weapon_data.name == "Fist": return
	
	var equipped_weapon = Globals.weapons_list[_current_equipped_weapon.weapon_data.name].instantiate()
	aim_pivot.add_child(equipped_weapon)
	equipped_weapon.z_index = 3
	equipped_weapon.set_deferred("monitoring", false)
	equipped_weapon.collision_shape_2d.set_deferred("disabled", true)
		
		

class_name  Pistol
extends Weapon

@onready var aim_pivot: Marker2D = $AimPivot

func _process(_delta: float) -> void:
	if Globals.current_weapon != self: return
	
	var fire_dir = Input.get_vector("fire_left", "fire_right", "fire_up", "fire_down")
	
	if fire_dir == Vector2.ZERO: return
	
	var bullet: Bullet = BULLET.instantiate()
	bullet.initialize(aim_pivot.global_position, fire_dir.normalized())
	
	add_child(bullet)

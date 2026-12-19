class_name Weapon
extends Node2D

@onready var pickup_area: Area2D = $PickupArea
@onready var collision_shape_2d: CollisionShape2D = $PickupArea/CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fire_timer: Timer = $FireTimer
@onready var aim_pivot: Marker2D = $AimPivot
@onready var fire_sound: AudioStreamPlayer2D = $FireSound
@onready var reload_timer: Timer = $ReloadTimer
@onready var reload_sound: AudioStreamPlayer2D = $ReloadSound

@export var weapon_data: WeaponData

var current_ammo: int = 0

var rof_factor: float = 10

var _is_firing: bool = false
var is_equipped: bool = false

const BULLET = preload("uid://csl30gfdh6328")

func _ready() -> void:
	fire_timer.wait_time = (1 / weapon_data.rate_of_fire) * rof_factor
	var tween: Tween = create_tween()
	tween.tween_property(self, "rotation_degrees", -90.0, 0.05)
	tween.tween_property(self, "rotation_degrees", 0, 0.2)
	current_ammo = weapon_data.max_ammo
	Globals.ammo_changed.connect(_on_ammo_changed)

func _process(_delta: float) -> void:
	if not is_equipped or weapon_data.name == 'Fist': return
	
	if current_ammo <= 0:
		fire_timer.stop()
		_is_firing = false
		if reload_timer.is_stopped():
			reload_timer.start(weapon_data.reload_time)
			var reload_time = weapon_data.reload_time
			var tween: Tween = create_tween()
			tween.tween_property(self, "position", Vector2(-20, 0), reload_time / 2)
			tween.tween_property(self, "position", Vector2(0, 0), reload_time / 2)
			reload_sound.play()
		return
	
	var fire_dir = Input.get_vector("fire_left", "fire_right", "fire_up", "fire_down")
	
	if fire_dir == Vector2.ZERO:
		_is_firing = false
		fire_timer.stop()
		return
		
	if not _is_firing:
		_is_firing = true
		shoot_bullet()
		Globals.emit_shoot_pressed()
		fire_timer.start()

func _on_pickup_area_body_entered(body: Node2D) -> void:
	if body is Player:
		Globals.emit_show_weapon_icon(self)


func _on_pickup_area_body_exited(body: Node2D) -> void:
	if body is Player:
		Globals.emit_remove_weapon_icon(self)

func shoot_bullet() -> void:
	var bullet: Bullet = BULLET.instantiate()
	aim_pivot.add_child(bullet)
	var dev_angle = deg_to_rad(randf_range(-weapon_data.deviation, weapon_data.deviation))
	bullet.init(aim_pivot.global_position, aim_pivot.global_rotation + dev_angle, weapon_data.dist_range, weapon_data.damage)
	fire_sound.play()

func _on_fire_timer_timeout() -> void:
	if _is_firing:
		shoot_bullet()
		Globals.emit_shoot_pressed()
		
func _on_ammo_changed(ammo: int) -> void:
	if is_equipped and current_ammo > 0: 
		current_ammo = ammo

func _on_reload_timer_timeout() -> void:
	if is_equipped:
		current_ammo = weapon_data.max_ammo
		Globals.emit_ammo_changed(current_ammo)
		Globals.emit_reload_finshed(current_ammo)
		

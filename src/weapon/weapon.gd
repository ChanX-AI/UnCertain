class_name Weapon
extends Node2D

@onready var pickup_area: Area2D = $PickupArea
@onready var collision_shape_2d: CollisionShape2D = $PickupArea/CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var fire_timer: Timer = $FireTimer

@export var weapon_data: WeaponData

const BULLET = preload("uid://csl30gfdh6328")

func _on_pickup_area_body_entered(body: Node2D) -> void:
	if body is Player:
		Globals.emit_show_weapon_icon(self)


func _on_pickup_area_body_exited(body: Node2D) -> void:
	if body is Player:
		Globals.emit_remove_weapon_icon(self)
		
#func enable() -> void:
	#set_deferred("monitoring", true)
	#collision_shape_2d.set_deferred("disabled", false)
	## global_position = Globals.player.global_position
	#show()
		#
#func disable() -> void:
	#set_deferred("monitoring", false)
	#collision_shape_2d.set_deferred("disabled", true)
	#hide()

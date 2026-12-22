class_name HurtBox
extends Area2D

@export var health_component: HealthComponent
@export var shooter: String

const DAMAGE_INDICATOR = preload("uid://d3m3hg8twmnxo")

var player_take_damage: bool = false

func _physics_process(_delta: float) -> void:
	if shooter == "PLAYER":
		var bodies = get_overlapping_bodies()
		
		for body in bodies:
			if body is Enemy:
				health_component.take_damage()

func _on_area_entered(area: Area2D) -> void:
	if area is Bullet:
		if area.shooter != shooter:
			health_component.take_damage(area.damage)
			area.queue_free()
			indicate_damage(area.damage)
			
func indicate_damage(damage: float) -> void:
	var offset_x = randf_range(-50, 30)
	var offset_y = randf_range(-50, 20)
	
	var di = DAMAGE_INDICATOR.instantiate() as DamageIndicator
	add_child(di)
	di.global_position = Vector2(global_position + Vector2(offset_x, offset_y))
	di.animate(str(int(damage)))
	

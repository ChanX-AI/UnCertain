class_name Enemy
extends CharacterBody2D

@export var player: Player

@onready var sprite: Sprite2D = $Visuals/Sprite

const SPEED: int = 180

func _physics_process(_delta: float) -> void:
	if player:
		velocity = SPEED * (player.global_position - global_position).normalized()
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	update_animations()
	
func update_animations() -> void:
	sprite.flip_h = velocity.x > 0

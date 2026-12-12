class_name Bullet
extends Area2D

@export var accelaration: float = 50.0

var _velocity: Vector2
var _init_position: Vector2

func initialize(pos: Vector2, velocity: Vector2) -> void:
	_init_position = pos
	_velocity = velocity

func _physics_process(delta: float) -> void:
	_velocity += Vector2.ONE * accelaration * delta
	global_position += _velocity * delta
	
	if global_position.x >= 700:
		queue_free()

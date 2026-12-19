class_name Bullet
extends Area2D

@export var speed: float = 700.0

const DISTANCE_LIMIT: float = 50

var max_distance: float
var distance_travelled: float
var damage: float
var shooter: String

func init(
	init_position: Vector2, 
	init_rotation: float, 
	dist_range: float, 
	p_damage: float = 0,
	p_shooter: String = "PLAYER"
) -> void:
	global_position = init_position
	global_rotation = init_rotation
	damage = p_damage
	shooter = p_shooter
	max_distance = DISTANCE_LIMIT * (dist_range) / 100;


func _physics_process(delta: float) -> void:
	global_position += Vector2.RIGHT.rotated(global_rotation) * speed * delta
	
	distance_travelled += delta
	
	if distance_travelled >= max_distance:
		queue_free()
	


func _on_body_entered(body: Node2D) -> void:
	if body is TileMapLayer:
		queue_free()

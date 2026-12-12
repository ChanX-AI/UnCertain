class_name Bullet
extends Area2D

@export var speed: float = 150.0
var max_distance: float
var distance_travelled: float

func init(init_position: Vector2, init_rotation: float, dist_range: float) -> void:
	global_position = init_position
	global_rotation = init_rotation
	max_distance = Globals.MAX_WORLD_DISTANCE * (dist_range) / 100;
func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	global_position += Vector2.RIGHT.rotated(global_rotation) * speed * delta
	
	distance_travelled += delta
	
	if distance_travelled >= max_distance:
		queue_free()
	

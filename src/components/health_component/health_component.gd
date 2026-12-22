class_name HealthComponent
extends Node2D

@onready var canvas_layer: CanvasLayer = $CanvasLayer
@onready var progress_bar: ProgressBar = $CanvasLayer/ProgressBar

@export var show_health_bar: bool = false

@export var current_health: float
@export var max_health: float = 100.0

func  _ready() -> void:
	canvas_layer.visible = show_health_bar
	current_health = max_health
	update_health_bar(current_health)
	
func take_damage(amount: float = 0.4) -> void:
	current_health = max(0, current_health - amount)
	update_health_bar(current_health)
	
	if current_health <= 0:
		get_parent().queue_free()
	
func heal(amount: float) -> void:
	current_health = min(max_health, current_health + amount)
	update_health_bar(current_health)
	
func update_health_bar(value: float) -> void:
	progress_bar.value = value
	
	
	

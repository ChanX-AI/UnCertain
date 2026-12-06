class_name Player
extends CharacterBody2D

@onready var weapon_container: Node = $WeaponContainer

@export var move_speed := 300.0

func _ready() -> void:
	Globals.player = self

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * move_speed
	
	move_and_slide()
	

	

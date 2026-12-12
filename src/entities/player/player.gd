class_name Player
extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var move_speed := 350.0

func _ready() -> void:
	Globals.player = self
	animation_player.play("RESET")

func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var effective_speed = move_speed * (1 -  (Globals.current_weapon.weapon_data.weight / 100))
	velocity = direction * effective_speed
	
	move_and_slide()
	animate(direction)
	
func animate(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		animation_player.play("idle")
	else:
		animation_player.play("move")
	

	

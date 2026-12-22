extends Node2D

@onready var enemy_spawn_timer: Timer = $EnemySpawnTimer
@onready var position_1: Marker2D = $EnemySpawnLocations/Position1
@onready var position_2: Marker2D = $EnemySpawnLocations/Position2
@onready var position_3: Marker2D = $EnemySpawnLocations/Position3
@onready var position_4: Marker2D = $EnemySpawnLocations/Position4
@onready var enemies: Node2D = $Enemies
@onready var player: Player = $Player

const ENEMY = preload("uid://dimhkcc5pq1or")

var positions = []

func _ready() -> void:
	Globals.weapon_dropped.connect(_on_weapon_dropped)
	Globals.current_weapon = Globals.weapons_list["Fist"].instantiate()
	
	positions = [position_1, position_2, position_3, position_4]
	
func _on_weapon_dropped(weapon: Weapon, ammo: int):
	weapon.global_position = Globals.player.global_position
	add_child(weapon)
	weapon.current_ammo = ammo
	
func _on_enemy_spawn_timer_timeout() -> void:
	if player:
		var pos = positions.pick_random() as Marker2D
		var enemy = ENEMY.instantiate() as Enemy
		
		enemies.add_child(enemy)
		enemy.global_position = pos.global_position
		enemy.player = player
	
	
	

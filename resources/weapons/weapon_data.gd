class_name WeaponData
extends Resource

enum WeaponType { SHORT, LONG }

@export var name: String
@export var type: WeaponType
@export var icon: Texture2D
@export_range(0, 100, 10) var damage: float = 10
@export_range(0, 100, 10) var accuracy: float = 60
@export_range(0, 100, 10) var rate_of_fire: float = 20
@export_range(0, 100, 10) var dist_range: float = 50
@export_range(0, 100, 10) var weight: float = 50

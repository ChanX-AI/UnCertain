extends Node

const WORLD: PackedScene = preload("uid://cxql46ewy4htc")

func load_game() -> void:
	get_tree().change_scene_to_packed(WORLD)

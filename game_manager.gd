extends Node

const WORLD: PackedScene = preload("uid://cxql46ewy4htc")
const MAIN_MENU = preload("uid://d1h7m08b33n0q")

func load_game() -> void:
	get_tree().change_scene_to_packed(WORLD)
	
func load_main_menu_screen() -> void:
	get_tree().change_scene_to_packed(MAIN_MENU)

extends Control

@onready var character: TextureButton = $Panel/Character
@onready var unavailable_screen: Control = $UnavailableScreen
@onready var game_music: AudioStreamPlayer = $GameMusic

var character_tween: Tween

func _ready() -> void:
	game_music.play()
	character_tween = create_tween()
	character_tween.set_loops()
	
	character_tween.tween_property(character, "scale", Vector2(1.04, 1.04), 0.8)
	character_tween.tween_property(character, "scale", Vector2(1, 1), 0.8)
	


func _on_multiplayer_btn_pressed() -> void:
	unavailable_screen.show()


func _on_friends_btn_pressed() -> void:
	unavailable_screen.show()


func _on_training_btn_pressed() -> void:
	game_music.stop()
	GameManager.load_game()


func _on_characters_btn_pressed() -> void:
	unavailable_screen.show()


func _on_weapons_btn_pressed() -> void:
	unavailable_screen.show()


func _on_close_pressed() -> void:
	unavailable_screen.hide()

class_name DamageIndicator
extends Control

@onready var damage: Label = $Damage

func animate(text: String) -> void:
	damage.text = text
	
	var tween := create_tween()
	tween.tween_property(damage, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(damage, "scale", Vector2(1.5, 1.5), 0.3)
	
	tween.finished.connect(queue_free)
	

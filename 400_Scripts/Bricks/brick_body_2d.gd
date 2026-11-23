class_name BrickBody2D
extends StaticBody2D

@export var durability : int = 1 
@export var colors : BrickColors
@export var score : int = 100

func _ready() -> void:
	modulate = colors.get_color(durability)
	
func loose_durability() -> void: 
	durability -= 1
	if durability <= 0 : 
		ScoreManager.add_score(score)
		queue_free()
	else : modulate = colors.get_color(durability)

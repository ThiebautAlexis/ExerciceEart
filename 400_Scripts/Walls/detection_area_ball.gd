class_name BallDetectionArea
extends Area2D

signal on_ball_entered(BallBody2D)

func _enter_tree() -> void:
	body_entered.connect(register_ingredient)
	
func _exit_tree() -> void:
	body_entered.disconnect(register_ingredient)

func register_ingredient(body : Node2D) -> void:
	if body is BallBody2D :
		on_ball_entered.emit(body)

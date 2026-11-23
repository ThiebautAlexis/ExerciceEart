class_name PlayerBody2D
extends CharacterBody2D

@export var speed : float = 10
@export var ball : BallBody2D
@export var is_magnetizing : bool

var looking_direction : Vector2 = Vector2.ONE

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action("player_move_left") || event.is_action("player_move_right")):
		var direction = Input.get_axis("player_move_left", "player_move_right")
		velocity = Vector2.RIGHT * direction
	if event.is_action_pressed("player_fire"):
		if(is_magnetizing && ball) :
			ball.reparent(get_tree().root)
			ball.velocity = looking_direction
			ball = null
			is_magnetizing = false

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta * speed)


func _on_reset_ball(_ball_body_2d: Variant) -> void:
	await get_tree().process_frame
	ball = _ball_body_2d
	ball.velocity = Vector2.ZERO
	ball.position = Vector2.UP * 32
	ball.reparent(self)
	is_magnetizing = true

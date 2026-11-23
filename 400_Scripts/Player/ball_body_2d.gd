class_name BallBody2D
extends CharacterBody2D


var speed : float = 500

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta * speed)
	if collision :
		velocity = -velocity.reflect(collision.get_normal())
		if collision.get_collider() is BrickBody2D : 
			collision.get_collider().loose_durability()
		if collision.get_collider() is PlayerBody2D : 
			var player_body = collision.get_collider() as PlayerBody2D
			if player_body.velocity.length() > 0 :
				velocity += player_body.velocity 
	velocity = velocity.normalized()
			

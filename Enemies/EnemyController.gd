extends CharacterBody2D

const SPEED = 300.0
const ACCELERATION = 0.02


func _physics_process(delta: float) -> void:
	
	var input_vector = Vector2.ZERO
	input_vector = position.direction_to(GameManager.Player.position) 
	input_vector = input_vector.normalized()
		
	look_at(position + velocity)
		
	velocity = velocity.lerp(input_vector * SPEED, ACCELERATION)
	move_and_slide()

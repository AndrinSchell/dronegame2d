extends CharacterBody2D


const SPEED = 400.0
const ACCELERATION = 0.05

func _physics_process(delta: float) -> void:

	#var direction := Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
	#if direction:
		#velocity = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.y = move_toward(velocity.y, 0, SPEED)
	#rotation = velocity.angle() 
	
	var input_vector = Vector2.ZERO
	input_vector = Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
	input_vector = input_vector.normalized()
	
	look_at(get_global_mouse_position())
	velocity = velocity.lerp(input_vector * SPEED, ACCELERATION)
	move_and_slide()

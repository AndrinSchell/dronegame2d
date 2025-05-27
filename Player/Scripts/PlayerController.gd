extends CharacterBody2D

const SPEED = 400.0
const ACCELERATION = 0.01

@onready var Turret = $AnimatedSprite2D/Turret
@onready var DebugTarget = $DebugTarget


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
	
	Turret.rotation = get_angle_to(get_global_mouse_position())
	
	look_at(position + velocity)
		
	velocity = velocity.lerp(input_vector * SPEED, ACCELERATION)
	move_and_slide()

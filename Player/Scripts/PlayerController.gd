extends CharacterBody2D
class_name PlayerController

# Movement
const SPEED = 500.0
const ACCELERATION = 0.01

# Combat
@onready var Turret = $AnimatedSprite2D/Turret


func _ready() -> void:
	GameManager.Player = self

func _physics_process(delta: float) -> void:
	
	var input_vector = Vector2.ZERO
	input_vector = Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
	input_vector = input_vector.normalized()
	
	Turret.rotation = get_angle_to(get_global_mouse_position())
	
	look_at(position + velocity)
		
	velocity = velocity.lerp(input_vector * SPEED, ACCELERATION)
	move_and_slide()

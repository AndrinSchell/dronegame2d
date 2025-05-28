extends CharacterBody2D

const SPEED = 350.0
const MAXACCELERATION = 0.04
const MINACCELERATION = 0.01
var CurrentAcceleration = 0.00

const FullAccelerationDistance = 50.5

var FollowOffsetRange = 20.0
const MaxFollowOffsetRange = 400.0
var OffsetVector = Vector2.ZERO
var OffsetVecIt = 0



func _physics_process(delta: float) -> void:
	OffsetVecIt += 1
	var distanceToPlayer = position.distance_to(GameManager.Player.position)
	
	if OffsetVecIt == 30:
		FollowOffsetRange = clamp((distanceToPlayer / 3) - 5, 0.0, MaxFollowOffsetRange)
		OffsetVector = Vector2(randf_range(FollowOffsetRange * -1,FollowOffsetRange),randf_range(FollowOffsetRange* -1,FollowOffsetRange))
		OffsetVecIt = 0
	
	
	
	var input_vector = Vector2.ZERO
	input_vector = position.direction_to(GameManager.Player.position + OffsetVector)
	input_vector = input_vector.normalized()
	
	
	CurrentAcceleration = clamp(MAXACCELERATION / (distanceToPlayer / 100) , MINACCELERATION, MAXACCELERATION)
	
		
	look_at(position + velocity)
		
	velocity = velocity.lerp(input_vector * SPEED, CurrentAcceleration)
	move_and_slide()

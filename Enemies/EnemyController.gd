extends CharacterBody2D

const SPEED = 400
const MAXACCELERATION = 0.07
const MINACCELERATION = 0.02
var CurrentAcceleration = 0.00
const FullAccelerationDistance = 280
var input_vector = Vector2.ZERO

var FollowOffsetRange = 20.0
const MaxFollowOffsetRange = 600
var OffsetVector = Vector2.ZERO
var OffsetVecIt = 0

@onready var FullDamageColor : Color = Color.RED #Color(0.51, 0.302, 1.0)

@onready var health_component : HealthComponent = $HealthComponent
@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var gun_component = $EnemyGunComponent

@export var REACTION_FRAME = 100
var reaction : int = 0

func _physics_process(delta: float) -> void:
	if health_component.isDead:
		velocity = Vector2.ZERO
		move_and_slide()
		return
	
	
	
	if reaction % REACTION_FRAME == 0:
		input_vector = position.direction_to(GameManager.Player.position + OffsetVector)
		input_vector = input_vector.normalized()
		
	if reaction >= 1000000:
		reaction = 0
	reaction += 1
	
	OffsetVecIt += 1
	var distanceToPlayer = position.distance_to(GameManager.Player.position)
	
	if OffsetVecIt == 30:
		FollowOffsetRange = clamp((distanceToPlayer / 3) - 5, 0.0, MaxFollowOffsetRange)
		OffsetVector = Vector2(randf_range(FollowOffsetRange * -1,FollowOffsetRange),randf_range(FollowOffsetRange* -1,FollowOffsetRange))
		OffsetVecIt = 0



	
	CurrentAcceleration = clamp((distanceToPlayer / FullAccelerationDistance) * MAXACCELERATION, MINACCELERATION, MAXACCELERATION)
	look_at(position + velocity)
		
	velocity = velocity.lerp((velocity.normalized() * 2 + input_vector).normalized() * SPEED, CurrentAcceleration)
	move_and_slide()

func _on_health_component_on_health_depleted() -> void:
	# TODO some sort of explosion
	GameManager.disable_all_collision_shapes(self)
	animated_sprite.hide()
	gun_component.shooting_condition = gun_component.ShootingCondition.Disabled
	gun_component.hide()
	set_physics_process(false)
	await  get_tree().create_timer(1).timeout
	queue_free()

func _on_hit_box_component_on_hitbox_entered(area: Area2D) -> void:
	if health_component.isDead:
		return
	#if area.is_in_group("Player"):
	#	health_component.set_Health(0.0)


func _on_hurtbox_component_on_damage_area_entered(area: Area2D, damage: float) -> void:
	if area.is_in_group("PlayerBullet"):
		health_component.update_Health(-damage)


func _on_health_component_on_health_changed() -> void:
	var health_percentage = health_component.get_health_percentage()
	var damage_percentage = (100.0 - health_percentage) / 100.0  # Invert: 0-1 range
	
	var tween = create_tween()
	tween.tween_property(animated_sprite, "modulate", 
		Color.WHITE.lerp(FullDamageColor, damage_percentage), 0.1)
	

extends CharacterBody2D
class_name PlayerController

# combat todo:
# use reload and delay variables


@export_category("Movement")
@export var SPEED = 400.0
@export var BOOSTSPEED = 800.0
@export var ACCELERATION = 0.02
@export var DECELERATION = .0005
@export var DECELERATION_BOOST = .002

var input_vector = Vector2.ZERO
@export var isAutoFly : bool = true


# Combat
@export_category("Combat")
@export var PrimaryBulletClass: PackedScene
@export var bullet_conf : BulletConfig

@onready var sprite = $AnimatedSprite2D/Turret
@onready var health_component = $HealthComponent
@onready var turret_marker = $AnimatedSprite2D/Turret/TurretMarker
@onready var shooting_timer = $AnimatedSprite2D/Turret/ShootingTimer
@export var shooting_delay_s : float = 0.15
@export var reload_time_s : float = 2.0
@export var Ammo : int
var shots_left : int 
@onready var rambox = $HitBoxComponent

#Energy System
@export_category("Energy System")


func _ready() -> void:
	GameManager.Player = self
	velocity = Vector2.UP
	rambox.add_to_group("PlayerBullet")

func _physics_process(delta: float) -> void:
	# Shooting
	sprite.rotation = get_angle_to(get_global_mouse_position())
	if Input.is_action_pressed("Shoot"):
		shoot()
	
	# Movement	
	input_vector = Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
	if input_vector.is_zero_approx() and isAutoFly:
		input_vector = velocity
	input_vector = input_vector.normalized()
	
	if Input.is_action_pressed("Boost"):
		velocity = velocity.lerp(Vector2(velocity.normalized() + input_vector).normalized()  * BOOSTSPEED, ACCELERATION)
	else:
		if velocity.length() > SPEED:
			velocity = velocity.lerp(velocity.limit_length(SPEED), DECELERATION_BOOST)
		#No Input (vector(0,0) is false)
		if not input_vector:
			velocity = velocity.lerp(Vector2.ZERO, DECELERATION)
		else:
			velocity = velocity.lerp(Vector2(velocity.normalized() + input_vector * 6).normalized() * SPEED, ACCELERATION)
		
		
	look_at(position + velocity)
	move_and_slide()

func _on_health_component_on_health_depleted() -> void:
	#print("DEATH")
	#get_tree().reload_current_scene()
	health_component.set_Health(100.0)
	
func shoot() -> void:
	if !shooting_timer.is_stopped():
		return
	else:
		shooting_timer.start(shooting_delay_s)
	
	if PrimaryBulletClass == null:
		return
	var bulletNode : Node2D = GameManager.spawnBullet(PrimaryBulletClass, turret_marker.global_position,bullet_conf)
	bulletNode.look_at(get_global_mouse_position())
	var bulletHitBox : HitBox = bulletNode.get_node_or_null("HitBoxComponent")
	if bulletHitBox == null:
		bulletNode.queue_free()
		return
		
	# TODO cleanup with bitmap (low prio)dd
	bulletHitBox.set_collision_layer_value(1, false)
	bulletHitBox.set_collision_layer_value(2, true)
	bulletHitBox.set_collision_layer_value(3, false)
	bulletHitBox.set_collision_mask_value(1, true)
	bulletHitBox.set_collision_mask_value(2, false)
	bulletHitBox.set_collision_mask_value(3, true)
	bulletHitBox.add_to_group("PlayerBullet")

func _on_health_component_on_health_changed() -> void:
	print("PlayerHealth: " + str(health_component.current_health))
	pass

func onDamageAreaEntered(area: Area2D, damage: float) -> void:
	if area.is_in_group("EnemyBullet"):
		health_component.update_Health(-damage)
	#if area.is_in_group("Enemy") or area.is_in_group("EnemyBullet"):
	#	health_component.update_Health(-damage)

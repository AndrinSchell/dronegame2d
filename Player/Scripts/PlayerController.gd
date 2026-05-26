extends CharacterBody2D
class_name PlayerController

# combat todo:
# use reload and delay variables
@onready var debug_lb : Label= $CanvasLayer/Control/VBoxContainer/HBoxContainer/DebugLabel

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
@export var shooting_delay_min : float = 0.01
var current_shooting_delay : float 
@export var reload_time_s : float = 2.0
@export var Ammo : int
var shots_left : int 
@onready var rambox = $HitBoxComponent

#Energy System
@export_category("Energy System")
enum EnergyCategory {GUN, MOVEMENT, SHIELD}
@export var max_energy : float = 150
@export var max_mov_energy: float = 100
var current_mov_energy: float = 50
@export var max_gun_energy: float = 100
var current_gun_energy: float = 50
@export var max_shield_energy: float = 100
var current_shield_energy: float = 50
var active_energy_types :int =  3
@export var available_energy : float = 150
var isBoosting = false
var isShooting = true

func _ready() -> void:
	GameManager.Player = self
	velocity = Vector2.UP
	rambox.add_to_group("PlayerBullet")
	current_shooting_delay = shooting_delay_s

func _physics_process(delta: float) -> void:
	# Shooting
	sprite.rotation = get_angle_to(get_global_mouse_position())
	if Input.is_action_pressed("Shoot"):
		shoot()
	else:
		isShooting = false
	
	# Movement	
	input_vector = Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
	if input_vector.is_zero_approx() and isAutoFly:
		input_vector = velocity
	input_vector = input_vector.normalized()
	
	if Input.is_action_pressed("Boost"):
		isBoosting = true
		
		velocity = velocity.lerp(Vector2(velocity.normalized() + input_vector).normalized()  * BOOSTSPEED, ACCELERATION)
	else:
		isBoosting = false
		if velocity.length() > SPEED:
			velocity = velocity.lerp(velocity.limit_length(SPEED), DECELERATION_BOOST)
		#No Input (vector(0,0) is false)
		if not input_vector:
			velocity = velocity.lerp(Vector2.ZERO, DECELERATION)
			
		else:
			velocity = velocity.lerp(Vector2(velocity.normalized() + input_vector * 6).normalized() * SPEED, ACCELERATION)

	if isBoosting and isShooting:
		divertEnergy(EnergyCategory.SHIELD, 50, true)
	elif isBoosting:
		divertEnergy(EnergyCategory.MOVEMENT, 100, false)
	elif isShooting:
		divertEnergy(EnergyCategory.GUN, 100, false)
	else:
		divertEnergy(EnergyCategory.SHIELD, 10, false)

	look_at(position + velocity)
	look_at(position + velocity)
	look_at(position + velocity)
	look_at(position + velocity)
	
	move_and_slide()
	
func divertEnergy(to: EnergyCategory, amount:float, awayFrom:bool = false):
	var actual_amount = (amount / available_energy) / active_energy_types
	print(actual_amount)
	if awayFrom:
		actual_amount *= -1
	match to:
		EnergyCategory.MOVEMENT:
			current_mov_energy 		+= actual_amount
			current_gun_energy 		-= actual_amount
			current_shield_energy	-= actual_amount
		EnergyCategory.GUN:
			current_mov_energy 		-= actual_amount
			current_gun_energy 		+= actual_amount
			current_shield_energy	-= actual_amount
		EnergyCategory.SHIELD:
			current_mov_energy 		-= actual_amount
			current_gun_energy 		-= actual_amount
			current_shield_energy	+= actual_amount
	
	current_mov_energy 		= clampf(current_mov_energy,0,max_mov_energy)
	current_gun_energy 		= clampf(current_gun_energy,0,max_gun_energy)
	current_shield_energy	= clampf(current_shield_energy,0,max_shield_energy)
	debug_lb.text = str(current_gun_energy) + ":g|m:" + str(current_mov_energy) + "|" + str(current_shield_energy) + "s|" 

func _on_health_component_on_health_depleted() -> void:
	#print("DEATH")
	#get_tree().reload_current_scene()
	health_component.set_Health(100.0)
	
func shoot() -> void:
	isShooting = true
	if !shooting_timer.is_stopped():
		return
	else:
		shooting_timer.start(shooting_delay_s)
	current_shooting_delay = clampf(shooting_delay_s - (shooting_delay_s * (current_gun_energy/max_gun_energy)),shooting_delay_min,shooting_delay_s)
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

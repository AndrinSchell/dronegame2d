extends CharacterBody2D
class_name PlayerController

# Movement
const SPEED = 400.0
const BOOSTSPEED = 800.0
const ACCELERATION = 0.02
@export var isAutoFly : bool = true

@export var PrimaryBulletClass: PackedScene

# Combat
@onready var Turret = $AnimatedSprite2D/Turret
@onready var health_component = $HealthComponent


func _ready() -> void:
	GameManager.Player = self
	velocity = Vector2.UP

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO
	input_vector = Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
	if input_vector.is_zero_approx() and isAutoFly:
		input_vector = velocity
	input_vector = input_vector.normalized()
	
	Turret.rotation = get_angle_to(get_global_mouse_position())
	
	look_at(position + velocity)
	
	if Input.is_action_pressed("Boost"):
		velocity = velocity.lerp(input_vector * BOOSTSPEED, ACCELERATION)
	else:
		velocity = velocity.lerp(input_vector * SPEED, ACCELERATION)
		
	if Input.is_action_pressed("Shoot"):
		shoot()
			
	move_and_slide()

func _on_health_component_on_health_depleted() -> void:
	#print("DEATH")
	#get_tree().reload_current_scene()
	health_component.set_Health(100.0)
	
func shoot() -> void:
	if PrimaryBulletClass == null:
		return
	var bulletNode : Node2D = GameManager._spawnNode2D(PrimaryBulletClass, Turret.global_position)
	bulletNode.look_at(get_global_mouse_position())
	var bulletHitBox : HitBox = bulletNode.get_node_or_null("HitBoxComponent")
	if bulletHitBox == null:
		bulletNode.queue_free()
		return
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
	if area.is_in_group("Enemy"):
		health_component.update_Health(-damage)

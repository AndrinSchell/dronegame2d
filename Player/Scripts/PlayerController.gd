extends CharacterBody2D
class_name PlayerController

# Movement
const SPEED = 400.0
const BOOSTSPEED = 800.0
const ACCELERATION = 0.02
@export var isAutoFly : bool = true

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
	move_and_slide()

func _on_health_component_on_health_depleted() -> void:
	#print("DEATH")
	#get_tree().reload_current_scene()
	health_component.set_Health(100.0)

func _on_health_component_on_health_changed() -> void:
	print("PlayerHealth: " + str(health_component.current_health))
	pass
	


func _on_area_2d_on_damage_area_entered(area: Area2D) -> void:
	var area_damage_component : DamageComponent = area.get_parent().get_node_or_null("DamageComponent")
	if area_damage_component == null:
		return
	area_damage_component.update_Health(-area_damage_component.damage_amount)
	


func onDamageAreaEntered(area: Area2D, damage: float) -> void:
	if area.is_in_group("Enemy"):
		health_component.update_Health(-damage)

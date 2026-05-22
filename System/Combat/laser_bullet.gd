extends CharacterBody2D
class_name LaserBullet
@onready var sprite: Sprite2D = $Sprite2D
@export var speed: float = 600
@export var alifeTime: float = 10.0
var isImpacting = false
var velocity_set = false
@onready var hitBoxComponent = $HitBoxComponent
var damage : float = 0
var color: Color

var time_alive: float = 0.0

func _ready() -> void:
	hitBoxComponent.damage_amount = damage
	sprite.modulate = color
	pass

func apply_config(config: BulletConfig) -> void:
	speed = config.Speed
	alifeTime = config.lifetime
	damage = config.damage
	color = config.color

func _physics_process(delta: float) -> void:
	if not velocity_set:
		velocity = transform.x.normalized() * speed
		velocity_set = true
		
	time_alive += delta
	if time_alive >= alifeTime:
		impact()
	move_and_slide()

func _on_hit_box_component_on_hitbox_entered(area: Area2D) -> void:
	impact()

func impact() -> void:
	if isImpacting:
		return
	isImpacting = true
	GameManager.disable_all_collision_shapes(self)
	set_physics_process(false)
	sprite.hide()
	await get_tree().create_timer(0.2).timeout
	queue_free()

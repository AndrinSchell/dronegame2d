extends CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
@export var speed: float = 600
@export var alifeTime: float = 10.0
var isImpacting = false
var velocity_set = false

var time_alive: float = 0.0

func _ready() -> void:
	#velocity = transform.x.normalized() * speed 
	pass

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

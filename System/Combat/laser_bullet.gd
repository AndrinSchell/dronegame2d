extends CharacterBody2D

@onready var sprite : Sprite2D = $Sprite2D

@export var speed : float = 600.0
@export var alifeTime : float = 30

func _ready() -> void:
	velocity = transform.y.normalized() * speed
	await  get_tree().create_timer(alifeTime).timeout
	impact()
	
func _physics_process(delta: float) -> void:
	velocity = transform.x.normalized() * speed
	move_and_slide()

func _on_hit_box_component_on_hitbox_entered(area: Area2D) -> void:
	# TODO play impact effect
	impact()
	
func impact() -> void:
	sprite.hide()
	await  get_tree().create_timer(.2).timeout
	queue_free()

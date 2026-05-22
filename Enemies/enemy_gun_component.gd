extends Node2D

var shootAtVector : Vector2

@export var PrimaryBulletClass: PackedScene
@onready var shooting_offset = $ShootingOffset

@export var shooting_delay : float = 1.0
@onready var shooting_timer = $Timer


enum TargetType {ShootForward,TargetPlayer ,TargetPlayerVelocity}
@export var target_type : TargetType = TargetType.ShootForward
@export var inaccuracy_amount : float = 0.0
@export var full_accuracy_range : float = shooting_range / 2 
var distance_to_player : float = 0.0

enum ShootingCondition {PlayerVisible, PlayerInRange, PlayerVisibleInRange, Disabled}
@export var shooting_condition : ShootingCondition = ShootingCondition.PlayerInRange
@export var shooting_range: float = 100.0

@export var bullet_conf : BulletConfig

func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if shooting_condition == ShootingCondition.PlayerInRange:
		distance_to_player = global_position.distance_to(GameManager.Player.global_position)
		if(distance_to_player <= shooting_range):
			shoot()
		
	if target_type != TargetType.ShootForward:
		look_at(shootAtVector)
	pass
	
	
func shoot():
	if !shooting_timer.is_stopped():
		return
	else:
		shooting_timer.start(shooting_delay)
		
	var bulletNode : Node2D = GameManager.spawnBullet(PrimaryBulletClass, shooting_offset.global_position, bullet_conf)
	shootAtVector = getTargetPosition()
	bulletNode.look_at(shootAtVector)
	var bulletHitBox : HitBox = bulletNode.get_node_or_null("HitBoxComponent")
	if bulletHitBox == null:
		bulletNode.queue_free()
		return
		
	# TODO cleanup with bitmap (low prio)
	bulletHitBox.set_collision_layer_value(1, false)
	bulletHitBox.set_collision_layer_value(2, false)
	bulletHitBox.set_collision_layer_value(3, true)
	bulletHitBox.set_collision_mask_value(1, true)
	bulletHitBox.set_collision_mask_value(2, true)
	bulletHitBox.set_collision_mask_value(3, false)
	bulletHitBox.add_to_group("EnemyBullet")
	
func getTargetPosition() -> Vector2:
	if target_type == TargetType.ShootForward:
		return global_position + global_position.direction_to(shooting_offset.global_position) * 10
	
	var corrected_inaccuracy_amt = clamp(distance_to_player - full_accuracy_range ,0.0,inaccuracy_amount)
	var OffsetVector = Vector2(randf_range(-(corrected_inaccuracy_amt / 2),corrected_inaccuracy_amt / 2),
	randf_range(-(corrected_inaccuracy_amt / 2), corrected_inaccuracy_amt / 2))
	
	if  target_type == TargetType.TargetPlayer:
		return GameManager.Player.position + OffsetVector
	elif  target_type == TargetType.TargetPlayerVelocity:
		return Vector2(GameManager.Player.position + GameManager.Player.velocity) + OffsetVector
	else:
		return Vector2.RIGHT

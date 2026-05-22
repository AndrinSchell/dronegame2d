extends Node

var Player:PlayerController = null # might need a function that then calls some sort of signal so other scripts know its ready


func _spawnNode2D(scene : PackedScene, position : Vector2) -> Node2D:
	var instance : Node2D = scene.instantiate()
	instance.global_position = position
	add_sibling(instance)
	return instance
	
func spawnBullet(scene: PackedScene, position: Vector2, config: BulletConfig = null) -> Node2D:
	var bullet = scene.instantiate() as LaserBullet
	bullet.global_position = position
	if config:
		bullet.apply_config(config)
	add_sibling(bullet)
	return bullet
	

func disable_all_collision_shapes(node: Node):
	for shape in node.find_children("*", "CollisionShape2D"):
		shape.set_deferred("disabled", true)
	for shape in node.find_children("*", "CollisionPolygon2D"):
		shape.set_deferred("disabled", true)

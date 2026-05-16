extends Node

var Player:PlayerController = null # might need a function that then calls some sort of signal so other scripts know its ready


func _spawnNode2D(scene : PackedScene, position : Vector2) -> Node2D:
	var instance : Node2D = scene.instantiate()
	instance.global_position = position
	add_sibling(instance)
	return instance
	

func disable_all_collision_shapes(node: Node):
	for shape in node.find_children("*", "CollisionShape2D"):
		shape.set_deferred("disabled", true)
	for shape in node.find_children("*", "CollisionPolygon2D"):
		shape.set_deferred("disabled", true)

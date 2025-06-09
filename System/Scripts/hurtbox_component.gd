extends Node2D


@export var health_component: HealthComponent

signal onDamageAreaEntered(body: Node2D)
signal onDamageAreaExited(body: Node2D)

func _on_body_entered(body: Node2D) -> void:
	print(get_parent().name + "collided with " + body.name)
	onDamageAreaEntered.emit(body)




func _on_body_exited(body: Node2D) -> void:
	onDamageAreaExited.emit(body)

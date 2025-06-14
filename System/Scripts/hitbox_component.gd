class_name HitBox extends Area2D

@export var damage_amount : float = 5

signal onHitboxEntered(area: Area2D)
signal onHitboxExited(area: Area2D)

func _on_area_entered(area: Area2D) -> void:
	onHitboxEntered.emit(area)

func _on_area_exited(area: Area2D) -> void:
	onHitboxExited.emit(area)

extends Node2D

signal onDamageAreaEntered(area: Area2D, damage: float)
signal onDamageAreaExited(area: Area2D)


func _on_area_entered(area: Area2D) -> void:
	var hitbox : HitBox = area.get_parent().get_node_or_null("HitBoxComponent")
	if hitbox != null:
		onDamageAreaEntered.emit(area, hitbox.damage_amount)

func _on_area_exited(area: Area2D) -> void:
	onDamageAreaExited.emit(area)

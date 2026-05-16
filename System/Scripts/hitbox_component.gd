class_name HitBox extends Area2D

@export var damage_amount : float = 5

signal onHitboxEntered(area: Area2D)
signal onHitboxExited(area: Area2D)
@export var OneHurtOnly = true
var hasDoneDamage = false

func _on_area_entered(area: Area2D) -> void:
	if  OneHurtOnly and hasDoneDamage:
		return
	if not hasDoneDamage:
		hasDoneDamage = true
	onHitboxEntered.emit(area)

func _on_area_exited(area: Area2D) -> void:
	onHitboxExited.emit(area)

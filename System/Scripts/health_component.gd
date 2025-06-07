extends Node2D

class_name HealthComponent

@export var invincible : bool = false

@export var max_health: float = 100.0
var current_health: float 

signal on_health_depleted
signal on_health_changed

func _ready() -> void:
	current_health = max_health

# add / substract health by providing a positive or negative health amount
func _updateHealth(amount: float):
	current_health = clamp(current_health + amount, 0.0, max_health) 
	emit_signal("on_health_changed")
	if current_health <= 0.0 and not invincible:
		emit_signal("on_health_depleted")

# Note: the value will be clamped to max health
func _setHealth(amount: float):
	current_health = clamp(amount, 0.0, max_health) 
	emit_signal("on_health_changed")
	if current_health <= 0.0 and not invincible:
		emit_signal("on_health_depleted")

extends Node2D

class_name HealthComponent

@export var invincible : bool = false

@export var max_health: float = 100.0
var current_health: float 

signal on_health_depleted
signal on_health_changed

var isDead : bool = false

func _ready() -> void:
	current_health = max_health

# add / substract health by providing a positive or negative health amount
func update_Health(amount: float):
	current_health = clamp(current_health + amount, 0.0, max_health) 
	emit_signal("on_health_changed")
	if current_health <= 0.0 and not invincible:
		isDead = true
		emit_signal("on_health_depleted")

# Note: the value will be clamped to max health
func set_Health(amount: float):
	current_health = clamp(amount, 0.0, max_health) 
	emit_signal("on_health_changed")
	if current_health <= 0.0 and not invincible:
		isDead = true
		emit_signal("on_health_depleted")
		
func get_health_percentage(NoDecimal: bool = false) -> float:
	if NoDecimal:
		return (current_health / max_health)
	else:
		return (current_health / max_health)*100

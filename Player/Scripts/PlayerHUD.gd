extends CanvasLayer

#@onready var HealthComponent = $"../HealthComponent"
#@onready var DebugLabel = $Control/GridContainer/DebugLabel

func _process(delta: float) -> void:
	pass
	#DebugLabel.text = str(get_parent().velocity.length())

func _on_health_component_on_health_changed() -> void:
	#DebugLabel.text = str(HealthComponent.current_health)
	pass # Replace with function body.


func _on_health_component_on_health_depleted() -> void:
	pass # Replace with function body.

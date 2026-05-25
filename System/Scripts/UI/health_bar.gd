extends TextureProgressBar

@export var health_component : HealthComponent


func _ready() -> void:
	call_deferred("ApplyHealthComponent")
	

func ApplyHealthComponent():
	
	if !health_component:
		health_component = get_parent().find_child("HealthComponent")
		if !health_component:
			printerr("HealthBar could not find HealthComponent in parent!")
	health_component.connect("on_health_changed",health_changed_handler)
	value = health_component.get_health_percentage(false)
	
	
func health_changed_handler():
	value = health_component.get_health_percentage(false)
	print(value)

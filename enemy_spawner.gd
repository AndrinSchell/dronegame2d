extends Node2D

@export var ClassToSpawn: PackedScene
@onready var interval_timer: Timer = $Timer
 
@export var spawning_interval: float = 5.0
@export var spawning_amount: int = 1

func _ready() -> void:
	interval_timer.wait_time = spawning_interval
	interval_timer.start()
	

func _on_timer_timeout() -> void:
	_spawnInstance()
	interval_timer.start()

func _spawnInstance() -> void:
	if ClassToSpawn == null:
		return
	
	for n in spawning_amount:
		var instance = ClassToSpawn.instantiate()
		add_sibling(instance)

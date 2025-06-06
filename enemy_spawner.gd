extends Node2D

@export var ClassToSpawn: PackedScene
@onready var interval_timer: Timer = $Timer
 
@export var spawning_interval: float = 5.0
@export var spawning_amount_per_interval: int = 1
@export var max_total_spawns : int = 5
var current_spawned_enemy_amount : int = 0

func _ready() -> void:
	interval_timer.wait_time = spawning_interval
	interval_timer.start()
	

func _on_timer_timeout() -> void:
	_spawnInstance()
	if current_spawned_enemy_amount >= max_total_spawns:
		interval_timer.stop()

func _spawnInstance() -> void:
	if ClassToSpawn == null:
		return
	
	for n in spawning_amount_per_interval:
		var instance = ClassToSpawn.instantiate()
		add_sibling(instance)
		current_spawned_enemy_amount += 1
	

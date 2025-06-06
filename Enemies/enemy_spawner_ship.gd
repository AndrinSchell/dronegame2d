extends CharacterBody2D

@onready var animated_sprite : AnimatedSprite2D = $AnimatedSprite2D


	


func _on_enemy_spawner_component_on_spawning_started() -> void:
	animated_sprite.play("open")


func _on_enemy_spawner_component_on_spawning_ended() -> void:
	animated_sprite.play("close")

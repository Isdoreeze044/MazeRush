extends Node2D

var enemy_scene = preload("res://scene/enemy.tscn")
@onready var player: CharacterBody2D = $player


func _on_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	add_child(enemy)
	enemy.direction = (player.global_position - global_position).normalized()
	enemy.global_position = player.global_position
	
	while enemy.global_position.distance_squared_to(player.global_position)<10000:
		enemy.position.x = randi_range(0,get_viewport_rect().size.x)
		enemy.position.y = randi_range(0,get_viewport_rect().size.y)
	
	
	
	
	
	
	
	

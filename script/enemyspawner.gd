extends Node2D
@onready var timer: Timer = $Timer

@export var enemy_scene : PackedScene


func _on_timer_timeout() -> void:
	var navigation_map = get_world_2d().navigation_map
	var random_position = NavigationServer2D.map_get_random_point(navigation_map,1,false)
	var enemy = enemy_scene.instantiate()
	enemy.global_position = random_position
	add_child(enemy)

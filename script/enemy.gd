extends CharacterBody2D

@onready var player = get_tree().get_first_node_in_group("player")
@export var speed = 14000
@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D
@onready var timer: Timer = $Timer
@onready var scream_sound: AudioStreamPlayer2D = $scream_sound

func _process(delta: float) -> void:
	if player:
		navigation_agent.target_position = player.global_position
		var next_position = navigation_agent.get_next_path_position()
		var direction = (next_position - global_position).normalized()
		velocity = direction * speed* delta
		
	
	move_and_slide()


func _on_area_2d_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body.is_in_group("player")and not body.is_dead:
		body.is_dead = true
		scream_sound.play()
		Engine.time_scale = 0.4
		print("You Died")
		timer.start()
		


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().change_scene_to_file("res://scene/deathscreen.tscn")
	

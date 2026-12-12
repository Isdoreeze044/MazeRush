extends Area2D

var direction:Vector2
var speed = 800    
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
var explosion_scene = preload("res://scene/enemy_explosion.tscn")

func _process(delta: float) -> void:
	global_position += direction * speed * delta
	

func _on_timer_timeout() -> void:
	queue_free()

func _on_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	queue_free()
	
	if body.is_in_group("enemy"):
		var explosion = explosion_scene.instantiate()
		get_tree().current_scene.add_child(explosion)
		explosion.global_position = body.global_position
		explosion.explode()
		body.queue_free()
		queue_free()
		
	


	

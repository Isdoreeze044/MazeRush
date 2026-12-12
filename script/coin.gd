extends Area2D

@onready var player = get_tree().get_first_node_in_group("player")
@onready var score_manger: Node = %score_manger
@onready var pickup: AudioStreamPlayer2D = $pickup




func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		pickup.play()
		score_manger.add_point()
		await pickup.finished
		queue_free()
		
			

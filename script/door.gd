extends Area2D

@onready var player = get_tree().get_first_node_in_group("player")
@onready var door: Area2D = $"."
@onready var marker_2d: Marker2D = $"../Marker2D"
@onready var vine_boom: AudioStreamPlayer2D = $vine_boom
var has_triggered = false





func _on_trick_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not has_triggered:
		has_triggered = true
		door.global_position = marker_2d.global_position
		vine_boom.play()
		
		

		
		

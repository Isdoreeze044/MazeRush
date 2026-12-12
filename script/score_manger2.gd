extends Node

@onready var label_2: Label = $"../door2/Label2"
@onready var label: Label = $Label
@onready var player = get_tree().get_first_node_in_group("player")
var collected_coins = 0
var required_coins = 10

func _process(delta: float) -> void:
	if required_coins == 0:
		label_2.hide()

func add_point():
	collected_coins += 1
	required_coins -= 1
	label.text = "Coins: "+ str(collected_coins)
	label_2.text = str(required_coins)
	
	


func _on_door_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and collected_coins == 10:
		print("Body Entered!")
		get_tree().change_scene_to_file("res://scene/level_completed.tscn")
		
	elif body.is_in_group("player") and collected_coins < 10 :
		print("Get required amount of coins")
	

extends Control

@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound


func _on_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/main_scene2.tscn")
	


func _on_button_2_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/main_scene.tscn")
	


func _on_button_3_button_down() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/main_scene_3.tscn")


func _on_back_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/startscreen.tscn")

extends Control


@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound


func _on_yes_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/startscreen.tscn")


func _on_no_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file(Global.previous_scene)

extends Control

@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound

func _ready() -> void:
	BackgroundMusic.start_music()

func _on_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/startscreen.tscn")

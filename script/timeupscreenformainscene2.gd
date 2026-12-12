extends Control

@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound



func _ready():

	modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(self,"modulate:a",1.0,1.0)


func _on_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file(Global.previous_scene)

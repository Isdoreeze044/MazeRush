extends Control


@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound
const main_scene = "res://scene/main_scene.tscn"
@onready var heartbeat_sound: AudioStreamPlayer2D = $heartbeat_sound

func _ready() -> void:
	modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(self,"modulate:a",1.0,1.0)
	heartbeat_sound.play()



func _on_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file(Global.previous_scene)
	

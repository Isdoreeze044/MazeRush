extends Control

@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound
@onready var cursorparticles: CPUParticles2D = $cursorparticles


func _ready() -> void:
	modulate.a= 0.0
	var tween = create_tween()
	tween.tween_property(self,"modulate:a",1.0,1.0)
	BackgroundMusic.play()
	
func _process(delta: float) -> void:
	cursorparticles.global_position = get_global_mouse_position()



func _on_replay_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/level_screen.tscn")
	


func _on_quit_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().quit()

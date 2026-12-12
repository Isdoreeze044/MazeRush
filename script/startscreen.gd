extends Control


@onready var button_click_sound: AudioStreamPlayer2D = $buttonClickSound
@onready var cursorparticles: CPUParticles2D = $cursorparticles

func _ready() -> void:
	BackgroundMusic.start_music()
	
func _process(delta: float) -> void:
	cursorparticles.global_position = get_global_mouse_position()
	


func _on_play_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/level_screen.tscn")


func _on_quit_button_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().quit()


func _on_options_pressed() -> void:
	button_click_sound.play()
	await button_click_sound.finished
	get_tree().change_scene_to_file("res://scene/helpscreen.tscn")

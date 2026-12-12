extends Control

const main_scene = "res://scene/main_scene.tscn"

func _ready() -> void:
	modulate.a= 0.0
	var tween = create_tween()
	tween.tween_property(self,"modulate:a",1.0,1.0)





func _on_button_pressed() -> void:
	get_tree().change_scene_to_file(main_scene)

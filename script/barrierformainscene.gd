extends Area2D

@export var red_duration: float = 3.0
@export var green_duration: float = 1.5

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer
@onready var scream_sound: AudioStreamPlayer2D = $scream_sound
@onready var audio_mainscene: AudioStreamPlayer2D = $"../../AudioStreamPlayer2D"
@onready var audio_mainscene2: AudioStreamPlayer2D = $"../AudioStreamPlayer2D"


var is_dangerous:bool = true

func _ready() -> void:
	BackgroundMusic.stop_music()
	body_entered.connect(_on_body_entered)
	start_barrier_cycle()
	
func start_barrier_cycle() -> void:
	while true:
		is_dangerous = true
		animated_sprite.play("redDoor")
		await get_tree().create_timer(red_duration).timeout
		
		is_dangerous = false
		animated_sprite.play("greenDoor")
		await get_tree().create_timer(green_duration).timeout
		


func _on_body_entered(body: Node2D) -> void:
	if is_dangerous and body.is_in_group("player") and not body.is_dead:
		body.is_dead = true
		audio_mainscene2.stop()
		scream_sound.play()
		Engine.time_scale = 0.4
		timer.start()


		
func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().change_scene_to_file("res://scene/deathscreen.tscn")

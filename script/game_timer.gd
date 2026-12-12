extends Control

const timeupscreen = "res://scene/timeupscreen.tscn"
@export var starting_time: int = 22
@onready var timer_label: Label = $TimerLabel
@onready var countdown: Timer = $Countdown
@onready var timer: Timer = $Timer
@onready var scream_sound: AudioStreamPlayer2D = $scream_sound



var time_left: int = 0
var is_running: bool = false

func _ready() -> void:
	time_left = starting_time
	update_timer_display()
	start_timer()
	
func start_timer()-> void:
	time_left = starting_time
	is_running = true
	update_timer_display()
	countdown.start()
	
func update_timer_display()-> void:
	var minutes: int = time_left/60
	var seconds: int = time_left % 60
	
	timer_label.text ="%02d:%02d"%[minutes,seconds]
	
func _on_countdown_timeout()-> void:
	if not is_running:
		return
		
	time_left -=1
	update_timer_display()
	
	if time_left <= 0:
		time_left = 0
		is_running = false
		countdown.stop()
		timer_label.text = "00:00"
		time_ran_out()
		var player = get_tree().get_first_node_in_group("player")
		player.is_dead = true

		
func time_ran_out()-> void:
	scream_sound.play()
	Engine.time_scale = 0.4
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().change_scene_to_file("res://scene/timeupscreen_2.tscn")
	print("Time's up!")

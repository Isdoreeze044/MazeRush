extends CharacterBody2D

var bullet_scene = preload("res://scene/bullet.tscn")
@onready var player: CharacterBody2D = $"."
const speed = 15000
@onready var shoot_point: Node2D = $shoot_point
@onready var shoot_sound: AudioStreamPlayer2D = $shoot_sound
var is_dead: bool = false
var save_scene: bool = false

func _ready() -> void:
	BackgroundMusic.stop_music()

func _process(delta: float) -> void:
	if is_dead:
		Global.previous_scene = get_tree().current_scene.scene_file_path
		velocity = lerp(velocity,Vector2.ZERO,0.1)
		move_and_slide()
		return

	if save_scene:
		Global.previous_scene = get_tree().current_scene.scene_file_path

	look_at(get_global_mouse_position())
	
	velocity.x = Input.get_axis("left","right")* speed * delta
	velocity.y = Input.get_axis("up","down")* speed * delta
	velocity = lerp(get_real_velocity(),velocity,0.1)
	
	
	if Input.is_action_just_pressed("shoot"):
		var bullet = bullet_scene.instantiate()
		get_parent().add_child(bullet)
		bullet.global_position = shoot_point.global_position
		bullet.direction = ((get_global_mouse_position()-shoot_point.global_position).normalized()) 
		bullet.global_rotation = player.global_rotation
		shoot_sound.play()
		
	if Input.is_action_just_pressed("Exittomenu"):
		save_scene = true
		await save_scene
		get_tree().change_scene_to_file("res://scene/esc_screen.tscn")
		

	
	
	move_and_slide()


	

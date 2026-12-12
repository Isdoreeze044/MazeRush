extends Node

@onready var particles: GPUParticles2D = $GPUParticles2D
@onready var explosion_sound: AudioStreamPlayer2D = $explosionSound

func explode():
	explosion_sound.play()
	particles.emitting = true
	await particles.finished
	queue_free()

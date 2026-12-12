extends AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func start_music():
	if not playing:
		play()
		
func stop_music():
	stop()
	

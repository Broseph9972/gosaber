extends AudioStreamPlayer

@export var bpm := 162.0
var beat := 0.0

func _process(_delta):
	var time = get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
	beat = time * bpm / 60.0

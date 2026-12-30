extends AudioStreamPlayer

@export var bpm := 162.0  # the speed right now
var beat := 0.0
var tempo_changes = []  # "b" is the beat it happens on, "m" is the new bpm

func _process(_delta):
	var time = get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
	beat = get_beat(time)

# Turns seconds into beats, even if the song changes speed
func get_beat(time):
	var last_change = 0.0
	if not tempo_changes.is_empty():
		bpm = tempo_changes[0]["m"]  # start from the first speed
	for change in tempo_changes:
		var seconds = (change["b"] - last_change) * 60.0 / bpm
		if time < seconds:
			break  # we haven't got to this change yet
		time -= seconds
		last_change = change["b"]
		bpm = change["m"]
	return last_change + time * bpm / 60.0

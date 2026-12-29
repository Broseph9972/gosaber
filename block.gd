extends MeshInstance3D

@export var hit_beat := 8.0
@export var speed := 4.0

func _process(_delta):
	var beats_left = hit_beat - $"../Conductor".beat
	position.z = -beats_left * speed

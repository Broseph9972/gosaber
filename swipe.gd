extends Node2D

const HIT_WINDOW := 0.15
const CUT_SIZE := 65.0

func _unhandled_input(event):
	if event is InputEventScreenDrag:
		var from = event.position - event.relative
		try_cut(from, event.position)

func try_cut(from, to):
	var conductor = $"../Conductor"
	for block in get_tree().get_nodes_in_group("blocks"):
		var beats_left = block.hit_beat - conductor.beat
		var seconds_left = beats_left * 60.0 / conductor.bpm
		if abs(seconds_left) > HIT_WINDOW:
			continue

		var spot = $"../Camera3D".unproject_position(Vector3(block.position.x, block.position.y, 0))
		var closest = Geometry2D.get_closest_point_to_segment(spot, from, to)
		if closest.distance_to(spot) < CUT_SIZE:
			block.queue_free()

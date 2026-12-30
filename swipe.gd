extends Node2D

const HIT_WINDOW := 0.15
const CUT_SIZE := 72.0
const MAX_ANGLE := 60.0  # how many degrees off the arrow you can be

var swipes = {}  # which way each finger has been moving lately

func _unhandled_input(event):
	if event is InputEventScreenTouch:
		swipes[event.index] = Vector2.ZERO  # finger went down or up, start fresh
	if event is InputEventScreenDrag:
		# mix the old movement with the new, so tiny wobbles don't matter
		swipes[event.index] = swipes.get(event.index, Vector2.ZERO) * 0.7 + event.relative
		var from = event.position - event.relative
		try_cut(from, event.position, swipes[event.index])

func try_cut(from, to, swipe):
	var conductor = $"../Conductor"
	for block in get_tree().get_nodes_in_group("blocks"):
		var beats_left = block.hit_beat - conductor.beat
		var seconds_left = beats_left * 60.0 / conductor.bpm
		if abs(seconds_left) > HIT_WINDOW:
			continue

		var way = block.DIRECTIONS[block.direction]
		if way != Vector2.ZERO and abs(swipe.angle_to(way)) > deg_to_rad(MAX_ANGLE):
			continue  # wrong direction

		var spot = $"../Camera3D".unproject_position(Vector3(block.position.x, block.position.y, 0))
		var closest = Geometry2D.get_closest_point_to_segment(spot, from, to)
		if closest.distance_to(spot) < CUT_SIZE:
			block.queue_free()

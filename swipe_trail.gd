extends Node2D
# Draws a fading line behind each finger, so you can see your swipes.

const LIFETIME := 0.15  # seconds before a bit of the trail is gone
const WIDTH := 14.0  # how thick the trail is at your finger
const COLOR := Color.WHITE

var trails = {}  # for each finger, a list of points: where it was, and its age

func _unhandled_input(event):
	if event is InputEventScreenTouch and event.pressed:
		trails[event.index] = [{"spot": event.position, "age": 0.0}]  # new swipe, new trail
	if event is InputEventScreenDrag and trails.has(event.index):
		trails[event.index].append({"spot": event.position, "age": 0.0})

func _process(delta):
	for trail in trails.values():
		for point in trail:
			point["age"] += delta
		# the oldest point is always first. Always keep one, so the next line has a start
		while trail.size() > 1 and trail[0]["age"] > LIFETIME:
			trail.pop_front()
	queue_redraw()  # run _draw again every frame

func _draw():
	for trail in trails.values():
		for i in range(1, trail.size()):
			var point = trail[i]
			# 1 is brand new, 0 is about to disappear
			var freshness = clamp(1.0 - point["age"] / LIFETIME, 0.0, 1.0)
			var size = WIDTH * freshness
			var color = Color(COLOR, freshness)
			draw_line(trail[i - 1]["spot"], point["spot"], color, size, true)

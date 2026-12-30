extends Node2D
# TEMPORARY: shows the 4x3 grid, and turns a spot's dots green while its block can be cut.
# To remove it, delete the HitGuide node in main.tscn and this file.

func _process(_delta):
	queue_redraw()  # run _draw again every frame

func _draw():
	# white dots on the corners of all 12 spots
	for col in 4:
		for row in 3:
			draw_dots(get_square(col, row), Color.WHITE, 3)

	# bigger green dots where it's time to cut
	var conductor = $"../Conductor"
	for block in get_tree().get_nodes_in_group("blocks"):
		var seconds_left = (block.hit_beat - conductor.beat) * 60.0 / conductor.bpm
		if abs(seconds_left) <= $"../Swipe".HIT_WINDOW:
			draw_dots(get_square(block.col, block.row), Color.GREEN, 7)

# One dot on each corner of a square
func draw_dots(square, color, size):
	draw_circle(square.position, size, color)  # top left
	draw_circle(Vector2(square.end.x, square.position.y), size, color)  # top right
	draw_circle(Vector2(square.position.x, square.end.y), size, color)  # bottom left
	draw_circle(square.end, size, color)  # bottom right

# Where a grid square is on the screen. It's the size of a block's front as it lands.
func get_square(col, row):
	var x = (col - 1.5) * 1.2
	var y = (row - 1) * 1.2
	var camera = $"../Camera3D"
	var top_left = camera.unproject_position(Vector3(x - 0.5, y + 0.5, 0.5))
	var bottom_right = camera.unproject_position(Vector3(x + 0.5, y - 0.5, 0.5))
	return Rect2(top_left, bottom_right - top_left)

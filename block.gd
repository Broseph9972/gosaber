extends MeshInstance3D

# Beat Saber's direction numbers, 0 to 8. On a screen, y goes DOWN, so up is -1.
const DIRECTIONS = [
	Vector2(0, -1),   # 0 up
	Vector2(0, 1),    # 1 down
	Vector2(-1, 0),   # 2 left
	Vector2(1, 0),    # 3 right
	Vector2(-1, -1),  # 4 up left
	Vector2(1, -1),   # 5 up right
	Vector2(-1, 1),   # 6 down left
	Vector2(1, 1),    # 7 down right
	Vector2.ZERO,     # 8 dot, any direction
]

@export var hit_beat := 8.0
@export var speed := 4.0
@export var col := 0  # 0 to 3, left to right
@export var row := 0  # 0 to 2, bottom to top
@export var color := 0  # 0 left, 1 right
@export var direction := 0  # which way to cut, see DIRECTIONS

func _ready():
	position.x = (col - 1.5) * 1.2
	position.y = (row - 1) * 1.2
	var mat = StandardMaterial3D.new()  # a new paint
	mat.albedo_color = Settings.hand_color(color)
	material_override = mat  # paint this cube

	var way = DIRECTIONS[direction]
	$Dot.visible = way == Vector2.ZERO
	$Arrow.visible = way != Vector2.ZERO
	$Arrow.rotation.z = -Vector2.UP.angle_to(way)  # turn the arrow to point that way

func _process(_delta):
	var beats_left = hit_beat - $"../Conductor".beat
	position.z = -beats_left * speed
	visible = beats_left < 16  # hide blocks that are still far away
	if beats_left < -2:
		queue_free()  # missed, and already behind the camera
	add_to_group("blocks")

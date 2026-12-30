extends MeshInstance3D

@export var hit_beat := 8.0
@export var speed := 4.0
@export var col := 0  # 0 to 3, left to right
@export var row := 0  # 0 to 2, bottom to top
@export var color := 0  # 0 left, 1 right

func _ready():
	position.x = (col - 1.5) * 1.2
	position.y = (row - 1) * 1.2
	var mat = StandardMaterial3D.new()  # a new paint
	mat.albedo_color = Settings.hand_color(color)
	material_override = mat  # paint this cube

func _process(_delta):
	var beats_left = hit_beat - $"../Conductor".beat
	position.z = -beats_left * speed
	add_to_group("blocks")

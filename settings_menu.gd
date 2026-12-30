extends Control

func _ready():
	show_colors()
	$Rows/Left/Picker.color_changed.connect(change_left)
	$Rows/Right/Picker.color_changed.connect(change_right)
	$Rows/Reset.pressed.connect(reset)
	$Rows/Back.pressed.connect(go_back)

# Makes the two color buttons show the current settings
func show_colors():
	$Rows/Left/Picker.color = Settings.left_color
	$Rows/Right/Picker.color = Settings.right_color

func change_left(new_color):
	Settings.left_color = new_color

func change_right(new_color):
	Settings.right_color = new_color

func reset():
	Settings.left_color = Settings.DEFAULT_LEFT
	Settings.right_color = Settings.DEFAULT_RIGHT
	show_colors()

func go_back():
	Settings.save_settings()
	get_tree().change_scene_to_file("res://menu.tscn")

extends Control
# Finds every map in the maps folder and makes a button for each one.

const MAPS_FOLDER := "res://maps"

func _ready():
	$Rows/Back.pressed.connect(go_back)
	find_maps(MAPS_FOLDER)

# Looks through a folder, and all the folders inside it
func find_maps(folder):
	if FileAccess.file_exists(folder + "/Info.dat"):
		add_song(folder)  # a Beat Saber map folder
	else:
		for file in DirAccess.get_files_at(folder):
			if file.get_extension() == "json":
				add_button(file.get_basename(), folder + "/" + file)
	for inside in DirAccess.get_directories_at(folder):
		find_maps(folder + "/" + inside)

# Adds one button for each difficulty listed in a song's Info.dat
func add_song(folder):
	var info = JSON.parse_string(FileAccess.get_file_as_string(folder + "/Info.dat"))
	if info == null or not info.has("_difficultyBeatmapSets"):
		push_error("Can't use the Info.dat in " + folder)
		return
	for mode in info["_difficultyBeatmapSets"]:
		for map in mode["_difficultyBeatmaps"]:
			var difficulty = map["_difficulty"].replace("Plus", "+")  # ExpertPlus -> Expert+
			if mode["_beatmapCharacteristicName"] != "Standard":
				difficulty = mode["_beatmapCharacteristicName"] + " " + difficulty
			add_button(info["_songName"] + " - " + difficulty, folder + "/" + map["_beatmapFilename"])

func add_button(text, path):
	var button = Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(0, 80)
	button.add_theme_font_size_override("font_size", 32)
	button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS  # long names end in ...
	button.mouse_filter = Control.MOUSE_FILTER_PASS  # lets you scroll by dragging on a button
	if not FileAccess.get_file_as_string(path).contains("\"colorNotes\""):
		button.text += " (not a v3 map)"
		button.disabled = true
	button.pressed.connect(play.bind(path))  # bind = remember which map this button is for
	$Rows/Scroll/Maps.add_child(button)

func play(path):
	Settings.chosen_map = path
	get_tree().change_scene_to_file("res://main.tscn")

func go_back():
	get_tree().change_scene_to_file("res://menu.tscn")

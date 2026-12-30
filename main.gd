extends Node3D

const BLOCK = preload("res://block.tscn")

@export_file var map_path := "res://maps/test.json"

func _ready():
	$MenuButton.pressed.connect(go_to_menu)
	$Conductor.finished.connect(go_to_menu)  # when the song ends
	if Settings.chosen_map != "":
		map_path = Settings.chosen_map  # picked in the level select
	if not FileAccess.file_exists(map_path):
		map_path = "res://maps/test.json"  # downloaded maps aren't in exports
	load_song(map_path.get_base_dir())
	for note in load_notes(map_path):
		var block = BLOCK.instantiate()  # make a new cube
		block.hit_beat = note.get("b", 0)  # beat
		block.col = note.get("x", 0)  # column
		block.row = note.get("y", 0)  # row
		block.color = note.get("c", 0)  # 0 left, 1 right
		block.direction = note.get("d", 0)  # arrow
		add_child(block)  # put it in the game

func go_to_menu():
	get_tree().change_scene_to_file("res://menu.tscn")

# If there's an Info.dat next to the map, play its song at its speed
func load_song(folder):
	var info_path = folder + "/Info.dat"
	if not FileAccess.file_exists(info_path):
		return  # no Info.dat, so keep the Conductor's own song
	var info = read_json(info_path)
	if info == null or not info.has("_songFilename"):
		push_error("Can't use this Info.dat: " + info_path)
		return
	$Conductor.tempo_changes = [{"b": 0.0, "m": info["_beatsPerMinute"]}]
	$Conductor.stream = AudioStreamOggVorbis.load_from_file(folder + "/" + info["_songFilename"])
	$Conductor.play()

func read_json(path):
	return JSON.parse_string(FileAccess.get_file_as_string(path))

# Reads a Beat Saber v3 map and gives back its list of notes
func load_notes(path):
	var map = read_json(path)
	if map == null:
		push_error("Couldn't read the map: " + path)
		return []
	if not map.has("colorNotes"):
		push_error("Not a v3 map: " + path)
		return []
	for change in map.get("bpmEvents", []):
		$Conductor.tempo_changes.append({"b": change.get("b", 0.0), "m": change["m"]})
	return map["colorNotes"]

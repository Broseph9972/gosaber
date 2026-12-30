extends Node3D

const BLOCK = preload("res://block.tscn")

@export_file var map_path := "res://maps/test.json"

func _ready():
	$MenuButton.pressed.connect(go_to_menu)
	$Conductor.finished.connect(go_to_menu)  # when the song ends
	for note in load_notes(map_path):
		var block = BLOCK.instantiate()  # make a new cube
		block.hit_beat = note.get("b", 0)  # beat
		block.col = note.get("x", 0)  # column
		block.row = note.get("y", 0)  # row
		block.color = note.get("c", 0)  # 0 left, 1 right
		add_child(block)  # put it in the game

func go_to_menu():
	get_tree().change_scene_to_file("res://menu.tscn")

# Reads a Beat Saber v3 map and gives back its list of notes
func load_notes(path):
	var text = FileAccess.get_file_as_string(path)
	var map = JSON.parse_string(text)
	if map == null:
		push_error("Couldn't read the map: " + path)
		return []
	if not map.has("colorNotes"):
		push_error("Not a v3 map: " + path)
		return []
	return map["colorNotes"]

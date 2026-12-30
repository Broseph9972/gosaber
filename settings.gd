extends Node
# Always loaded, so any script can use it by writing Settings.something

const SAVE_PATH := "user://settings.cfg"
const DEFAULT_LEFT := Color.YELLOW
const DEFAULT_RIGHT := Color.CYAN

var left_color := DEFAULT_LEFT
var right_color := DEFAULT_RIGHT
var chosen_map := ""  # set by the level select, not saved

func _ready():
	load_settings()

# Blocks and sabers both ask this, so their colors always match
func hand_color(hand):
	if hand == 0:
		return left_color
	return right_color

func save_settings():
	var file = ConfigFile.new()
	file.set_value("colors", "left", left_color)
	file.set_value("colors", "right", right_color)
	file.save(SAVE_PATH)

func load_settings():
	var file = ConfigFile.new()
	if file.load(SAVE_PATH) != OK:
		return  # nothing saved yet, keep the defaults
	left_color = file.get_value("colors", "left", DEFAULT_LEFT)
	right_color = file.get_value("colors", "right", DEFAULT_RIGHT)

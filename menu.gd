extends Control

func _ready():
	$Buttons/Play.pressed.connect(play)
	$Buttons/Settings.pressed.connect(open_settings)

func play():
	get_tree().change_scene_to_file("res://main.tscn")

func open_settings():
	get_tree().change_scene_to_file("res://settings_menu.tscn")

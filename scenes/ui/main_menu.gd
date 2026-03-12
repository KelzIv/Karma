extends Control

func _ready():
	%Start.pressed.connect(start)
	%Quit.pressed.connect(quit_game)
	
func start():
	get_tree().change_scene_to_file('res://scenes/main.tscn')

func quit_game():
	get_tree().quit()

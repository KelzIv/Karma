extends Control

@onready var pause_menu = $PauseMenuPanel
@onready var background = $Background

func _ready():
	%Resume.pressed.connect(resume_game)
	%Quit.pressed.connect(quit_game)
	
	pause_menu.visible = false
	background.visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS

func _input(event):
	if event.is_action_pressed("ui_menu"):
		pause_menu.visible = !pause_menu.visible
		background.visible = pause_menu.visible
		get_tree().paused = pause_menu.visible

func resume_game():
	pause_menu.visible = false
	background.visible = false
	get_tree().paused = false

func quit_game():
	get_tree().paused = false
	get_tree().change_scene_to_file('res://scenes/ui/main_menu.tscn')  

extends Node2D

@onready var light = $Light
@onready var glare = $Glare

func _input(event):
	if event.is_action_pressed("ui_accept"):
		light.visible = !light.visible
		glare.visible = !glare.visible
	

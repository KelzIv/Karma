extends Node2D

@onready var house_lights = $HouseLights
@onready var canvas_modulate = $CanvasModulate
@onready var street_lights = $StreetLights

func _input(event):
	if event.is_action_pressed("ui_accept"):
		house_lights.visible = !house_lights.visible
		canvas_modulate.visible = !canvas_modulate.visible
	

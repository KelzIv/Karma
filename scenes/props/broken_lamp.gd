extends Node2D

@onready var light = $Light
@onready var glare = $Glare

var flicker_delay = 0.05
var timer = 0

func _process(delta):
	timer += delta
	var light_energy = randf_range(1, 1.5)
	if timer > flicker_delay:
		
		light.energy = light_energy
		glare.energy = light_energy
		timer = 0

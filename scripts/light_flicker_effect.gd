extends Light2D

var invert_ramp = false
@export var min_energy = 0.5
@export var max_energy = 1
@export var flicker_delay = 0.05
@export var flicker_chance = 1.0
var time = 0.0


func _process(delta):
	time += delta
	var light_energy = energy
	if randf() < flicker_chance:
		light_energy = randf_range(min_energy, max_energy)
	if time > flicker_delay:
		energy = light_energy
		time = 0

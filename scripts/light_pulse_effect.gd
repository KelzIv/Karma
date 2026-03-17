extends Light2D


@export var speed = 2.5  # How fast it pulses
@export var min_energy = 0.13
@export var max_energy = 0.25
var time = 0.0

func _process(delta):
	time += delta * speed
	# Light pulse solution improved by ChatGPT
	energy = lerp(min_energy, max_energy, (sin(time) + 1.0) / 2.0) # Smooth pulse


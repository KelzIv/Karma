extends Node2D

@onready var light = $Light
@onready var glare = $Glare

var flicker_delay = 0.05
var timer = 0

func _process(delta):

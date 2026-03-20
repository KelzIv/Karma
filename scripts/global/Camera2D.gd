extends Camera2D

@export var player: CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.x = clamp(player.position.x,214,1066)
	position.y = clamp(player.position.y,120,600)

extends Node2D

@onready var canvas_modulate = $CanvasModulate
@onready var audio_stream_player_2d_2 = $AudioStreamPlayer2D2
@onready var audio_stream_player_2d = $AudioStreamPlayer2D
@onready var flashlight = $Node2D/Iso/Flashlight


var target_normal = Color(1, 1, 1, 1)  # original
var dark = false  # state toggle

func _input(event):
	if event.is_action_pressed("ui_accept"):
		dark = !dark  # toggle state
		if (!dark):
			canvas_modulate.color = Color(1, 1, 1, 1)
		else:
			audio_stream_player_2d.stop()
			audio_stream_player_2d_2.play()
	if event.is_action_pressed("ui_page_up"):
		flashlight.visible = !flashlight.visible
			

func _process(delta):
	if (dark):
		
		canvas_modulate.color = lerp(canvas_modulate.color, Color(0.03,0.03,0.03,1), delta*20)
		

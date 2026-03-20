extends Node2D

@onready var canvas_modulate = $CanvasModulate
@onready var ambient = $Ambient
@onready var power_off = $PowerOff


@onready var flashlight = $Node2D/Iso/Flashlight
@onready var checkpoint_1 = $Checkpoint1
@onready var checkpoint_2 = $Checkpoint2
@onready var checkpoint_3 = $Checkpoint3


var target_normal = Color(1, 1, 1, 1)  # original
var dark = false  # state toggle

func lights_off():
	dark = true  # toggle state
	power_off.play()
	ambient.stop()

func _process(delta):
	# Smooth ramp down
	if (dark):
		canvas_modulate.color = lerp(canvas_modulate.color, Color(0.03,0.03,0.03,1), delta*20)

func _on_checkpoint_1_body_entered(body):
	checkpoint_1.queue_free()
	lights_off()


func _on_checkpoint_2_body_entered(body):
	# checkpoint1 must be done
	if !is_instance_valid(checkpoint_1):
		checkpoint_2.queue_free()
		flashlight.visible = true
		


func _on_checkpoint_3_body_entered(body):
	if !is_instance_valid(checkpoint_2):
		get_tree().change_scene_to_file("res://scenes/levels/night_level/basement2.tscn")
